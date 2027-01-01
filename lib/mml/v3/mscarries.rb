# frozen_string_literal: true

module Mml
  module V3
    class Mscarries < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::MathExpressionNoneCarry
      include Base::Mscarries
    end
  end
end
