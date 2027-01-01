# frozen_string_literal: true

module Mml
  module V2
    class Fn < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::ContentExpression
      include Base::Content::Fn
    end
  end
end
