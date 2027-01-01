# frozen_string_literal: true

module Mml
  module V3
    class Mstack < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::StackExpression
      include Base::Mstack
    end
  end
end
