# frozen_string_literal: true

module Mml
  module V3
    class Mrow < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::MathExpression
      include Base::Mrow
      include Base::V3Common
    end
  end
end
