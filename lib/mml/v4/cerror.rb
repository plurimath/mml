# frozen_string_literal: true

module Mml
  module V4
    class Cerror < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Cerror
    end
  end
end
