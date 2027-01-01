# frozen_string_literal: true

module Mml
  module V4
    class Bvar < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::BvarContent
      include Base::Content::Bvar
    end

    class Condition < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Condition
    end

    class Interval < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Interval
    end

    class Lambda < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::LambdaContent
      include Base::Content::Lambda
    end

    class Inverse < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Inverse
    end

    class Degree < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Degree
    end

    class Piecewise < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::PiecewiseContent
      include Base::Content::Piecewise
    end

    class Piece < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Piece
    end

    class Otherwise < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Otherwise
    end

    class Sep < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Sep
    end

    class Bind < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ApplyContent
      include Base::Content::Bind
    end
  end
end
