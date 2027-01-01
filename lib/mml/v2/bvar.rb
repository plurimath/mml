# frozen_string_literal: true

module Mml
  module V2
    class Bvar < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::BvarContent
      include Base::Content::Bvar
    end
  end
end
