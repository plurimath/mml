# frozen_string_literal: true

module Mml
  module V4
    class Munder < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::MathExpression
      include Base::Munder
      include Base::V4Attributes

      xml do
        namespace Namespace
      end
    end
  end
end
