# frozen_string_literal: true

require "spec_helper"
require "mml"

RSpec.describe "Mi spacing attributes" do
  %w[V2 V3].each do |version|
    it "round-trips lspace/rspace on #{version}::Mi" do
      xml = '<m:math xmlns:m="http://www.w3.org/1998/Math/MathML">' \
            '<m:mi lspace="0em" rspace="thickmathspace">x</m:mi></m:math>'
      math = Mml.const_get(version)::Math.from_xml(xml)
      mi = math.to_xml
      expect(mi).to include(%q{rspace="thickmathspace"})
      expect(mi).to include(%q{lspace="0em"})
    end
  end
end
