# frozen_string_literal: true

require "spec_helper"

RSpec.describe Mml::Native do
  before do
    require_native!
  end

  let(:v3_xml) do
    '<math xmlns="http://www.w3.org/1998/Math/MathML">' \
      "<mfrac><mi>a</mi><mi>b</mi></mfrac></math>"
  end

  let(:v4_xml) do
    '<math xmlns="http://www.w3.org/1998/Math/MathML">' \
      "<mrow><mi>x</mi><mo>+</mo><mi>y</mi></mrow></math>"
  end

  it "loads the native extension" do
    expect(described_class.available?).to be(true)
  end

  it "reports the transport ABI version" do
    expect(described_class.abi_version).to eq(1)
  end

  it "reports the engine version" do
    expect(described_class.engine_version).to match(/\A\d+\.\d+\.\d+\z/)
  end

  it "round-trips a MathML 3 document" do
    expect(described_class.v3_round_trip(v3_xml))
      .to eq(Mml.parse(v3_xml, version: 3).to_xml)
  end

  it "round-trips a MathML 4 document" do
    expect(described_class.v4_round_trip(v4_xml))
      .to eq(Mml.parse(v4_xml, version: 4).to_xml)
  end

  it "raises a typed error when the engine refuses the document" do
    expect { described_class.v3_round_trip("<math><mi>") }
      .to raise_error(RuntimeError, /malformed XML/)
  end

  it "raises a typed error for a refused MathML 4 document" do
    expect { described_class.v4_round_trip("<math><mi>") }
      .to raise_error(RuntimeError, /malformed XML/)
  end
end
