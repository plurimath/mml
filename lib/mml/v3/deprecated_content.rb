# frozen_string_literal: true

module Mml
  module V3
    # Fn represents a function applied to arguments (MathML 2 compatibility).
    class Fn < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Fn
    end

    class Reln < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Reln
    end

    class Declare < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Declare
    end

    class Share < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Share
    end
  end
end
