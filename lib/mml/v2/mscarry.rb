# frozen_string_literal: true

module Mml
  module V2
    class Mscarry < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::MathExpressionNone
      include Base::Mscarry
    end
  end
end
