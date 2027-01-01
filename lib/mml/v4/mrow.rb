# frozen_string_literal: true

module Mml
  module V4
    class Mrow < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::MathExpression
      include Base::Mrow
      include Base::V3Common
      include Base::V4Attributes

      attribute :mathvariant, :string

      xml do
        namespace Namespace
        map_attribute "mathvariant", to: :mathvariant
      end
    end
  end
end
