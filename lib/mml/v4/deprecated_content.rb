# frozen_string_literal: true

module Mml
  module V4
    # Fn represents a function applied to arguments (MathML 2 compatibility).
    class Fn < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Fn
    end

    # Reln represents a relation (MathML 2 compatibility).
    class Reln < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Reln
    end

    # Declare declares a mathematical object (MathML 2 compatibility).
    class Declare < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Declare
    end

    # Share enables reuse of subexpressions (MathML 2 compatibility).
    class Share < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Share
    end
  end
end
