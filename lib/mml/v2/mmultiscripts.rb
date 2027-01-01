# frozen_string_literal: true

module Mml
  module V2
    class Mmultiscripts < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::MathExpressionNone
      include Base::Mmultiscripts
    end
  end
end
