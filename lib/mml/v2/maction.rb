# frozen_string_literal: true

module Mml
  module V2
    class Maction < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::MathExpression
      include Base::Maction
    end
  end
end
