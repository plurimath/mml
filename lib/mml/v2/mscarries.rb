# frozen_string_literal: true

module Mml
  module V2
    class Mscarries < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::MathExpressionNoneCarry
      include Base::Mscarries
    end
  end
end
