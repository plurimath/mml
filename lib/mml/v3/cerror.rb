# frozen_string_literal: true

module Mml
  module V3
    class Cerror < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Cerror
    end
  end
end
