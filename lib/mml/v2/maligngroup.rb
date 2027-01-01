# frozen_string_literal: true

module Mml
  module V2
    class Maligngroup < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Maligngroup
    end
  end
end
