# frozen_string_literal: true

require "lutaml/model"

module Mml
  class Error < StandardError; end

  SUPPORTED_VERSIONS = [2, 3, 4].freeze
  UNSPECIFIED_CONTEXT = Object.new.freeze

  # Returns the appropriate XML adapter, respecting the host application's
  # configuration: Lutaml::Model::Config.xml_adapter_type, so users control
  # the adapter from a single configuration point.
  module_function

  def default_adapter
    Lutaml::Model::Config.xml_adapter_type
  end

  autoload :Namespace, "mml/namespace"
  autoload :Portable, "mml/portable"
  autoload :CommonElements, "mml/common_elements"
  autoload :Context, "mml/context"
  autoload :ContextOptions, "mml/context_options"
  autoload :ContextConfiguration, "mml/context_configuration"
  autoload :DefinitionTimeTypes, "mml/definition_time_types"
  autoload :LazyElements, "mml/lazy_elements"
  autoload :Native, "mml/native"
  autoload :VersionedParser, "mml/versioned_parser"
  autoload :Base, "mml/base"
  autoload :V2, "mml/v2"
  autoload :V3, "mml/v3"
  autoload :V4, "mml/v4"

  def parse(
    input,
    namespace_exist: true,
    version: 3,
    context: UNSPECIFIED_CONTEXT,
    register: nil
  )
    parser_for(version).parse(
      input,
      namespace_exist: namespace_exist,
      context: Mml::ContextOptions.normalize_context_option(
        context: context,
        register: register,
        default_context: nil,
        warning_source: "Mml.parse",
      ),
    )
  end

  def parser_for(version)
    return Mml::V2 if version == 2
    return Mml::V3 if version == 3
    return Mml::V4 if version == 4

    raise Error, "Unsupported MathML version: #{version}"
  end
end
