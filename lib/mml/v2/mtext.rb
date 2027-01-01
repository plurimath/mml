# frozen_string_literal: true

module Mml
  module V2
    class Mtext < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Mtext
    end
  end
end
