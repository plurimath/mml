# frozen_string_literal: true

module Mml
  module V3
    class Math < CommonElements
      include Base::Math
      include Base::V3Common

      attribute :overflow, :string

      xml do
        map_attribute "overflow", to: :overflow
      end

      # This version's chosen adapter (Configuration.adapter=) applies to its
      # own serialization too; the process-wide lutaml adapter stays the
      # host application's.
      def to_xml(*args, **kwargs)
        Configuration.with_adapter { super }
      end
    end
    MathWithNamespace = Math
  end
end
