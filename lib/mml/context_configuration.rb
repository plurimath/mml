# frozen_string_literal: true

module Mml
  module ContextConfiguration
    def context_id
      self::CONTEXT_ID
    end

    # Expose the version's built-in context without mutating global state.
    def context
      Lutaml::Model::GlobalContext.context(context_id)
    end

    # Create the built-in context or a derived context with substitutions.
    def create_context(
      id:,
      registry: nil,
      fallback_to: [context_id],
      substitutions: []
    )
      normalized_id = Mml::ContextOptions.normalize_context_reference(id)

      return populate_context! if normalized_id == context_id

      Lutaml::Model::GlobalContext.unregister_context(normalized_id) if Lutaml::Model::GlobalContext.context(normalized_id)
      create_type_context(
        id: normalized_id,
        registry: registry || Lutaml::Model::TypeRegistry.new,
        fallback_to: normalize_fallbacks(fallback_to),
        substitutions: substitutions,
      )
    end

    # Explicitly rebuild the built-in version context.
    def populate_context!
      Lutaml::Model::GlobalContext.unregister_context(context_id) if context
      base_type_context
    end

    # Register a batch of models for this version and rebuild the built-in
    # context once. The version modules register their element ids as lazy
    # element types through this method: one context rebuild and one
    # snapshot publish instead of one per element.
    def register_lazy_models(registrations)
      registered_models.merge!(registrations)
      populate_context!
      Context.publish_snapshot!
      registrations
    end

    # Register a model now and remember it for later rebuilds.
    def register_model(klass, id:)
      normalized_id = id.to_sym
      registered_models[normalized_id] = klass
      (context || populate_base_context).registry.register(normalized_id, klass)
      clear_cache(klass)
      Context.publish_snapshot!
      klass
    end

    def register
      Mml::ContextOptions.warn_register_deprecation("#{name}.register")
      deprecated_register_context_id || context_id
    end

    def register=(value)
      Mml::ContextOptions.warn_register_deprecation("#{name}.register=")
      id = Mml::ContextOptions.normalize_context_reference(value)
      Context.current.state(self)[:deprecated_register_context_id] = id
      Context.publish_snapshot!
      create_context(id: id) unless Lutaml::Model::GlobalContext.context(id)
    end

    # The XML adapter this version's own XML work runs under: the choice
    # made with #adapter= when there is one, else the host application's
    # Lutaml::Model::Config.xml_adapter_type.
    def adapter
      chosen_adapter || Lutaml::Model::Config.xml_adapter_type
    end

    # Choose the adapter for this version's own parsing and serialization.
    # The choice lives on the Mml::Context of this Ractor and is applied
    # through Lutaml::Model::AdapterScope around the work; the process-wide
    # Lutaml::Model::Config.xml_adapter_type belongs to the host application
    # and is never written here.
    def adapter=(adapter)
      Context.current.state(self)[:adapter] = adapter
      Context.publish_snapshot!
    end

    # Runs a block of this version's XML work under the adapter chosen with
    # #adapter=. Without a choice the host's adapter applies as configured.
    def with_adapter(&block)
      chosen = chosen_adapter
      return yield unless chosen

      Lutaml::Model::AdapterScope.with({ xml: chosen }, &block)
    end

    # Convenience API for setting up model substitutions.
    # Creates a derived context with the given substitutions.
    #
    # @param models [Hash] A hash mapping original classes to substitute classes
    #   e.g., { Mml::V4::Mover => Overset }
    #
    # @example
    #   Mml::V4::Configuration.custom_models = { Mml::V4::Mover => Overset }
    #   math = Mml::V4.parse(xml, context: :custom_models)
    def custom_models=(models)
      substitutions = models.map do |from_type, to_type|
        { from_type: from_type, to_type: to_type }
      end
      create_context(id: :custom_models, substitutions: substitutions)
      Context.current.state(self)[:default_context_id] = :custom_models
      Context.publish_snapshot!
    end

    def custom_models
      registered_substitutions ||= {}
    end

    def default_context_id
      Context.current.state(self)[:default_context_id] || context_id
    end

    def clear_custom_models
      Context.current.state(self)[:default_context_id] = nil
      Context.publish_snapshot!
    end

    private

    def populate_base_context
      base_type_context
    end

    def create_type_context(id:, registry:, fallback_to:, substitutions: [])
      Lutaml::Model::GlobalContext.create_context(
        id: id,
        registry: registry,
        fallback_to: fallback_to,
        substitutions: substitutions,
      ).tap do
        Lutaml::Model::GlobalContext.clear_caches
      end
    end

    def base_type_context
      create_type_context(
        id: context_id,
        registry: populated_registry,
        fallback_to: [:default],
      )
    end

    def populated_registry
      registry = LazyElements::Registry.new
      registry.bulk_register(registered_models)
      registered_models.each_value do |klass|
        clear_cache(klass) unless LazyElements.deferred?(klass)
      end
      registry
    end

    def normalize_fallbacks(fallback_to)
      Array(fallback_to).map do |fallback|
        Mml::ContextOptions.normalize_context_reference(fallback)
      end
    end

    def registered_models
      Context.current.state(self)[:registered_models] ||= {}
    end

    def chosen_adapter
      Context.current.state(self)[:adapter]
    end

    def deprecated_register_context_id
      Context.current.state(self)[:deprecated_register_context_id]
    end

    def clear_cache(klass)
      return unless klass.is_a?(Class) && (klass <= Lutaml::Model::Serialize)

      klass.clear_cache(context_id)
    end
  end
end
