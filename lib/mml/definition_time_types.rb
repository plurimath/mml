# frozen_string_literal: true

require "lutaml/model"

module Mml
  # Definition-time type placeholders for the mapped element attributes.
  #
  # When a model class is defined and its XML mapping is finalized,
  # lutaml validates that every mapped attribute has a usable type
  # (Lutaml::Xml::Mapping#validate_mapped_attribute_types!). That validation
  # resolves each attribute's type through
  # Lutaml::Model::Config.default_register -- the :default context, which
  # only knows the built-in types. Mml's element types live in the version
  # contexts (e.g. :mml_v3) and, while a version's classes are loading, are
  # not registered there yet either. So every mapped element attribute
  # (e.g. `attribute :mi_value, :mi`) resolves to UnknownTypeError, for
  # every rule of every class -- tens of thousands of exceptions while the
  # version's models load. The validation only asks whether the resolved
  # type is a Serializable (Attribute#validate_attr_type!) and discards the
  # answer, so a placeholder is all it needs.
  #
  # This module lends the default context one placeholder Serializable
  # class for each element id while a version's models load, and takes the
  # entries back as soon as loading finishes. The default context is left
  # as it was found, and parse-time type resolution is unaffected: it
  # resolves through the version context, never through the default one.
  # Version registration runs under VersionedParser::REGISTRATION_LOCK, so
  # the placeholder windows of different versions never overlap.
  #
  # The alternative of registering the real classes (or lazily, via Proc)
  # in the default context does not work here: the same element id names a
  # different class in each version, and a Proc lookup would fire an
  # autoload mid-finalization -- the re-entry `materialize: false` exists to
  # prevent. Validation only needs the type's shape (a Serializable or a
  # Type::Value), so a placeholder is enough.
  module DefinitionTimeTypes
    # Stand-in type for the definition-time validation: a Serializable
    # (which is all Attribute#validate_attr_type! requires) that is never
    # instantiated.
    class ElementPlaceholder < Lutaml::Model::Serializable
    end

    module_function

    # Runs the block with the default type context resolving each id in
    # `ids` to ElementPlaceholder. Ids already registered in that context
    # (e.g. built-in types such as :int) are left alone, and only the
    # entries added here are removed afterwards.
    def with_element_placeholders(ids)
      context = default_context
      registry = context&.registry
      added = []
      return yield unless registry

      types = registry.types
      ids.each do |id|
        key = id.to_sym
        next if types.key?(key)

        # Fill the registry directly: TypeRegistry#register republishes
        # the global snapshot per entry, and this window runs for every
        # on-demand element class load. One publish at the end of the
        # window is equivalent. The epoch bump invalidates negative
        # lookups cached for this name before the placeholder appeared.
        types[key] = ElementPlaceholder
        bump_epoch(key)
        added << key
      end

      yield
    ensure
      if registry
        remove_placeholders(registry, added)
        # A materialize: true lookup during the block could have cached the
        # placeholder; drop those entries together with the placeholders.
        Lutaml::Model::GlobalContext.resolver.clear_cache(context.id)
        publish_snapshot
      end
    end

    # Republishes the global context snapshot so worker Ractors see the
    # default context without the placeholders. Older lutaml (before
    # 0.12.36) does not define GlobalContext.publish_snapshot!; there is no
    # snapshot to refresh then, so the call is skipped.
    def publish_snapshot(global_context = Lutaml::Model::GlobalContext)
      return unless defined?(global_context.publish_snapshot!)

      global_context.publish_snapshot!
    end

    # Invalidates negative type-resolution cache entries for +key+ when
    # this lutaml carries the per-name registration epoch; older lutaml
    # does not cache failed resolutions.
    def bump_epoch(key)
      return unless defined?(Lutaml::Model::RegistrationEpoch)

      Lutaml::Model::RegistrationEpoch.bump!(key)
    end

    def default_context
      Lutaml::Model::GlobalContext.context(
        Lutaml::Model::Config.default_register,
      ) || Lutaml::Model::GlobalContext.default_context
    end

    def remove_placeholders(registry, added)
      types = registry.types
      added.each do |id|
        types.delete(id) if types[id].equal?(ElementPlaceholder)
      end
    end
  end
end
