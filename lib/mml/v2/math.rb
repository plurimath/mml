# frozen_string_literal: true

module Mml
  module V2
    class Math < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::MathRoot
      include Base::Math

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
