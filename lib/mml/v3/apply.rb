# frozen_string_literal: true

module Mml
  module V3
    class Apply < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v3
      end

      include Base::ContentModels::ApplyContent
      include Base::Content::Apply
    end
  end
end
