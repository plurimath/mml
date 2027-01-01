# frozen_string_literal: true

module Mml
  module V2
    class Vector < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::LambdaContent
      include Base::Content::Vector
    end

    class Matrix < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::LambdaContent
      include Base::Content::Matrix
    end

    class Matrixrow < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::LambdaContent
      include Base::Content::Matrixrow
    end

    class Determinant < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Determinant
    end

    class Transpose < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Transpose
    end

    class Selector < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Selector
    end

    class Vectorproduct < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Vectorproduct
    end

    class Scalarproduct < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Scalarproduct
    end

    class Outerproduct < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Outerproduct
    end
  end
end
