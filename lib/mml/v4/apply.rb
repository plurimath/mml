# frozen_string_literal: true

module Mml
  module V4
    class Apply < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v4
      end

      include Base::ContentModels::ApplyContent
      include Base::Content::Apply
    end
  end
end
