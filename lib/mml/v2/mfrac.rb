# frozen_string_literal: true

module Mml
  module V2
    class Mfrac < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::MathExpression
      include Base::Mfrac
    end
  end
end
