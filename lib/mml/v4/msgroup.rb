# frozen_string_literal: true

module Mml
  module V4
    class Msgroup < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::StackExpression
      include Base::Msgroup
      include Base::V4Attributes

      xml do
        namespace Namespace
      end
    end
  end
end
