# frozen_string_literal: true

module Mml
  module V2
    class Piece < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Piece
    end
  end
end
