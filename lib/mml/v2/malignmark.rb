# frozen_string_literal: true

module Mml
  module V2
    class Malignmark < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Malignmark
    end
  end
end
