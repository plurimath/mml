# frozen_string_literal: true

module Mml
  module V4
    class Annotation < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Annotation
    end
  end
end
