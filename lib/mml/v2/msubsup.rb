# frozen_string_literal: true

module Mml
  module V2
    class Msubsup < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::MathExpression
      include Base::Msubsup
    end
  end
end
