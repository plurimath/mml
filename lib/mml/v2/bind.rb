# frozen_string_literal: true

module Mml
  module V2
    class Bind < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::ApplyContent
      include Base::Content::Bind
    end
  end
end
