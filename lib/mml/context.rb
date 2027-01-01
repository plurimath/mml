# frozen_string_literal: true

module Mml
  # The per-Ractor operating state that is not global read-only content:
  # per-owner registries and flags (each version's registered models, the
  # deprecated register selection, the custom-models default context, the
  # model-registration flag). Lutaml's type contexts themselves belong to
  # Lutaml::Model::GlobalContext.
  #
  # Contexts are never shared between Ractors: a worker Ractor seeds its
  # Context from the snapshot the main Ractor published
  # (publish_snapshot!), which carries only shareable values (symbols and
  # class references).
  class Context
    SCOPE_KEY = :mml_context_scope
    DEFAULT_KEY = :mml_default_context
    DEFAULT_LOCK = Mutex.new

    class << self
      # The Context in effect: the innermost Context.with binding, else the
      # Ractor's default Context.
      def current
        Thread.current[SCOPE_KEY] || default
      end

      def with(context)
        previous = Thread.current[SCOPE_KEY]
        Thread.current[SCOPE_KEY] = context
        yield context
      ensure
        Thread.current[SCOPE_KEY] = previous
      end

      def default
        if main_ractor?
          with_default_lock { @default ||= new }
        else
          Ractor.current[DEFAULT_KEY] ||= from_snapshot(snapshot)
        end
      end

      def main_ractor?
        !defined?(Ractor) || Ractor.current == Ractor.main
      end

      # Explicitly useful and safe sharing: the main Ractor's registries
      # (shareable values only), for workers spawned afterwards.
      def publish_snapshot!
        return nil unless main_ractor? && defined?(@default) && @default

        @snapshot = @default.snapshot
        nil
      end

      # Deep-freezes +value+ so that it can be read from non-main Ractors.
      def share(value)
        defined?(Ractor) ? Ractor.make_shareable(value) : value
      end

      def snapshot
        @snapshot
      end

      def from_snapshot(snapshot)
        context = new
        context.load_snapshot(snapshot) if snapshot
        context
      end

      private

      def with_default_lock(&block)
        DEFAULT_LOCK.synchronize(&block)
      end
    end

    def initialize
      @lock = Mutex.new
      @states = {}.compare_by_identity
      @runtime_values = {}
    end

    # A per-Ractor value that is not part of the published snapshot
    # (a load monitor, for instance, which is not Ractor-shareable).
    def runtime_value(key)
      with_lock do
        @runtime_values[key] ||= yield
      end
    end

    # The per-owner state hash, keyed by the owning module (a version module
    # or its Configuration module).
    def state(owner)
      with_lock { @states[owner] ||= {} }
    end

    # A frozen, shareable copy of the per-owner state for workers.
    def snapshot
      copy = with_lock do
        @states.to_h do |owner, values|
          [owner, values.to_h { |key, value| [key, value.is_a?(Hash) ? value.dup : value] }]
        end
      end
      defined?(Ractor) ? Ractor.make_shareable(copy) : copy
    end

    # Seed this Context from a published snapshot (copies the inner hashes
    # so the worker can still add registrations of its own).
    def load_snapshot(snapshot)
      with_lock do
        @states = snapshot.to_h do |owner, values|
          [owner, values.to_h { |key, value| [key, value.is_a?(Hash) ? value.dup : value] }]
        end
      end
    end

    private

    def with_lock(&block)
      return yield unless @lock

      @lock.synchronize(&block)
    end
  end
end
