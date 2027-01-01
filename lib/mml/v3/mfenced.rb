# frozen_string_literal: true

module Mml
  module V3
    class Mfenced < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::MathExpression
      include Base::Mfenced
    end
  end
end
