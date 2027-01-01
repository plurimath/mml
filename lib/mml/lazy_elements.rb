# frozen_string_literal: true

require "monitor"
require "lutaml/model"

module Mml
  # Lazy element types for a version module.
  #
  # A version module used to `const_get` every element class when it loaded
  # (Mml::V3.register_models!), building every class's XML mapping at module
  # load time. Instead each element id is registered with a lightweight
  # Deferred class: a bare Serializable subclass that carries only the
  # element's identity. The real class is loaded from its autoload file the
  # first time an actual value needs it, inside a DefinitionTimeTypes
  # placeholder window so the class's definition-time validation does not
  # pay the UnknownTypeError storm.
  module LazyElements
    # Whether a worker Ractor may load an element class on demand.
    # Ruby 3.4 allows autoload from a non-main Ractor; earlier Rubies
    # raise Ractor::UnsafeError. Engines without Ractor have no worker
    # to serve.
    WORKER_AUTOLOAD = if defined?(Ractor)
                        version = RUBY_VERSION.split(".").map(&:to_i)
                        version[0] > 3 ||
                          (version[0] == 3 && version[1] >= 4)
                      else
                        true
                      end

    class << self
      # Build the deferred stand-in for one version element.
      def build(version_module, id, constant_name)
        klass = Class.new(Lutaml::Model::Serializable)
        klass.extend(DeferredClass)
        klass.configure_lazy_element(version_module, id, constant_name)
        klass
      end

      def deferred?(value)
        value.is_a?(Class) && value.singleton_class.include?(DeferredClass)
      end

      # The element ids of a version.
      def element_ids(version_module)
        version_module::MODEL_REGISTRATIONS.map(&:first)
      end

      # Serializes the placeholder window and class load of one element
      # within a Ractor. The window writes the Ractor's default type
      # context; overlapping windows would let one loader's cleanup pull
      # the placeholders out from under another loader's validation.
      # Per-Ractor, so a worker builds its own (a shared Mutex is not
      # Ractor-shareable).
      def load_lock
        Mml::Context.current.runtime_value(:lazy_element_load_lock) do
          Monitor.new
        end
      end

      # Per-Ractor cache of deferred type -> real class.
      def resolved_cache
        Mml::Context.current.state(self)[:resolved_lazy] ||= {}
      end

      def worker_autoload?
        WORKER_AUTOLOAD
      end

      # Resolve every registered element id now. Where a worker Ractor
      # cannot autoload (Ruby < 3.4), the version modules use this to
      # keep eager registration and the Ractor contract intact.
      def preload!(version_module)
        registry = version_module::Configuration.context.registry
        element_ids(version_module).each do |id|
          type = registry.lookup(id)
          type.resolve_lazy! if deferred?(type)
        end
      end
    end

    # Registry that resolves a deferred element type to its real class once
    # the class has been loaded.
    class Registry < Lutaml::Model::TypeRegistry
      # Fill the registry in one pass: one publish instead of one per entry.
      def bulk_register(entries)
        entries.each do |id, klass|
          key = id.to_sym
          @types[key] = klass
          bump_epoch(key)
        end
        Lutaml::Model::GlobalContext.publish_snapshot! if
          defined?(Lutaml::Model::GlobalContext.publish_snapshot!)
        self
      end

      def lookup(name)
        key = name.to_sym
        value = @types[key]
        if LazyElements.deferred?(value)
          loaded = value.loaded_class
          return loaded if loaded

          return value
        end
        return value unless value.is_a?(Proc)

        @types[key] = value.call
      end

      private

      # Invalidates negative type-resolution cache entries for +key+ when
      # this lutaml carries the per-name registration epoch; older lutaml
      # does not cache failed resolutions.
      def bump_epoch(key)
        return unless defined?(Lutaml::Model::RegistrationEpoch)

        Lutaml::Model::RegistrationEpoch.bump!(key)
      end
    end

    # Class methods of a deferred element type. Everything that needs the
    # real model class resolves it on demand; the mapping-less fast paths
    # (nil cast, empty mapping lookup) answer without loading.
    module DeferredClass
      attr_reader :lazy_element_id

      def configure_lazy_element(version_module, id, constant_name)
        @lazy_version_module = version_module
        @lazy_element_id = id
        @lazy_constant_name = constant_name
        # Frozen so the shared class carries only Ractor-shareable state.
        @lazy_name = "#{version_module.name}::#{constant_name}".freeze
        self
      end

      def name
        @lazy_name
      end

      def to_s
        @lazy_name
      end

      def inspect
        "#<Mml deferred element #{@lazy_name}>"
      end

      def lutaml_default_register
        @lazy_version_module::Configuration.context_id
      end

      # The real class when this Ractor has already loaded it, else nil.
      def loaded_class
        mod = @lazy_version_module
        return unless mod.autoload?(@lazy_constant_name).nil? &&
          mod.const_defined?(@lazy_constant_name, false)

        mod.const_get(@lazy_constant_name, false)
      end

      # Load the real class (once per Ractor) inside the definition-time
      # placeholder window and return it.
      def resolve_lazy!
        cache = LazyElements.resolved_cache
        cached = cache[self]
        return cached if cached

        real = loaded_class
        unless real
          LazyElements.load_lock.synchronize do
            real = loaded_class
            unless real
              ids = LazyElements.element_ids(@lazy_version_module)
              real = DefinitionTimeTypes.with_element_placeholders(ids) do
                @lazy_version_module.const_get(@lazy_constant_name, false)
              end
            end
          end
        end
        cache[self] = real
      end

      def model
        loaded_class || self
      end

      def cast(value)
        return nil if value.nil?

        resolve_lazy!.cast(value)
      end

      def new(...)
        resolve_lazy!.new(...)
      end

      def apply_mappings(doc, format, options = {})
        resolve_lazy!.apply_mappings(doc, format, options)
      end

      def from(format, data, options = {})
        resolve_lazy!.from(format, data, options)
      end

      def of(format, doc, options = {})
        resolve_lazy!.of(format, doc, options)
      end

      def from_xml(data, options = {})
        resolve_lazy!.from_xml(data, options)
      end

      def of_xml(doc, options = {})
        resolve_lazy!.of_xml(doc, options)
      end

      # An unloaded element carries no mapping: rule matching falls back to
      # the parent mapping's namespace (identical answer), and the leptris
      # plan compiler defers the child row per node instead of resolving
      # every mapped element class up front.
      def mappings_for(format, register = nil)
        real = loaded_class
        return real.mappings_for(format, register) if real
        return nil if format.to_sym == :xml

        resolve_lazy!.mappings_for(format, register)
      end

      def method_missing(name, ...)
        resolve_lazy!.public_send(name, ...)
      end

      def respond_to_missing?(_name, _include_private = false)
        true
      end
    end
  end
end
