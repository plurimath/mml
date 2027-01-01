# frozen_string_literal: true

module Mml
  module V3
    class Mfrac < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::MathExpression
      include Base::Mfrac
    end
  end
end
