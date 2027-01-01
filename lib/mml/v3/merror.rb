# frozen_string_literal: true

module Mml
  module V3
    class Merror < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::MathExpression
      include Base::Merror
    end
  end
end
