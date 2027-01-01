# frozen_string_literal: true

module Mml
  module V2
    class Mspace < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Mspace
    end
  end
end
