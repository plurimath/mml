# frozen_string_literal: true

module Mml
  module V3
    class Mstyle < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::MathExpression
      include Base::Mstyle
      include Base::V3Common
      include Base::DeprecatedFontAttributes
      include Base::V3Only::StyleAttributes
    end
  end
end
