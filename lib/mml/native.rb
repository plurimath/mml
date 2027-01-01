# frozen_string_literal: true

module Mml
  # The MRI native tier: the platform gem's compiled extension defines
  # Mml::Native through magnus (mml-rs's `ruby` feature) with the
  # transport queries and the v3/v4 parse-and-serialize round trips; this
  # Ruby side only reports availability and loads the extension lazily.
  # The extension is an optional engine tier: when it is absent (a source
  # install without a Rust toolchain, or an engine without C-extension
  # support) `Mml.parse` keeps serving through the pure-Ruby lutaml model.
  module Native
    class << self
      # First call performs the lazy extension load: binding the statically
      # linked engine costs on startup, and `require "mml"` must stay cheap
      # for consumers that only parse with the pure-Ruby model.
      def available?
        native_load!
        extension_loaded?
      end

      def extension_loaded?
        native_load! == :loaded
      end

      private

      def native_load!
        state = Mml::Context.current.state(Mml::Native)
        return state[:native_state] if state[:native_state]

        state[:native_state] = load_extension
      end

      # rake-compiler installs the extension under the running Ruby's
      # version directory; a source install puts it on the load path flat.
      def load_extension
        return :loaded if methods.include?(:v3_round_trip)

        require "mml/#{RUBY_VERSION.split('.').take(2).join('.')}/mml_native"
        :loaded
      rescue LoadError
        require_flat_extension
      rescue StandardError => e
        raise unless ractor_unsafe?(e)

        :unavailable
      end

      def require_flat_extension
        require "mml/mml_native"
        :loaded
      rescue LoadError
        :unavailable
      end

      def ractor_unsafe?(error)
        (defined?(Ractor::IsolationError) &&
          error.is_a?(Ractor::IsolationError)) ||
          (defined?(Ractor::UnsafeError) &&
            error.is_a?(Ractor::UnsafeError))
      end
    end

    # The transport functions (abi_version, engine_version, v3_round_trip,
    # v4_round_trip) exist once the extension loads, so the first reference
    # to this module loads it; a platform without the extension has none of
    # them.
    available?
  end
end
