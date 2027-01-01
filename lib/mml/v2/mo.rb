# frozen_string_literal: true

module Mml
  module V2
    class Mo < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::NoChildren
      include Base::Mo
      include Base::V3Only::OperatorAttributes
    end
  end
end
