# frozen_string_literal: true

module Mml
  module V2
    class Mstyle < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::MathExpression
      include Base::Mstyle
      include Base::DeprecatedFontAttributes
    end
  end
end
