# frozen_string_literal: true

module Mml
  module V2
    class Lambda < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::LambdaContent
      include Base::Content::Lambda
    end
  end
end
