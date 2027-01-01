# frozen_string_literal: true

module Mml
  module V3
    class Annotation < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::NoChildren
      include Base::Content::Annotation
    end
  end
end
