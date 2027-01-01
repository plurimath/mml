# frozen_string_literal: true

module Mml
  module V2
    class Mfenced < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::MathExpression
      include Base::Mfenced
    end
  end
end
