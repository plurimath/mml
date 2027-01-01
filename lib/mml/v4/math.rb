# frozen_string_literal: true

module Mml
  module V4
    class Math < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::MathRoot
      include Base::Math
      include Base::V3Common
      include Base::V4Attributes

      xml do
        namespace Namespace
      end

      # This version's chosen adapter (Configuration.adapter=) applies to its
      # own serialization too; the process-wide lutaml adapter stays the
      # host application's.
      def to_xml(*args, **kwargs)
        Configuration.with_adapter { super }
      end
    end

    MathWithNamespace = Math
  end
end
