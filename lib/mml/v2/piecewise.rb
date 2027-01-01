# frozen_string_literal: true

module Mml
  module V2
    class Piecewise < Lutaml::Model::Serializable
      def self.lutaml_default_register
        :mml_v2
      end

      include Base::ContentModels::PiecewiseContent
      include Base::Content::Piecewise
    end
  end
end
