# frozen_string_literal: true

module Mml
  module V2
    class Reln < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::ContentExpression

      xml do
        namespace Mml::Namespace
        element "reln"
        mixed_content
      end
    end
  end
end
