# frozen_string_literal: true

module Mml
  module V3
    class Mlongdiv < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::StackExpression
      include Base::Mlongdiv
    end
  end
end
