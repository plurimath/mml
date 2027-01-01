# frozen_string_literal: true

module Mml
  module V2
    class Mlabeledtr < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Mlabeledtr
    end
  end
end
