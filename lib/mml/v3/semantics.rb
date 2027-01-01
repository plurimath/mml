# frozen_string_literal: true

module Mml
  module V3
    class Semantics < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::SemanticsContent
      include Base::Semantics
    end
  end
end
