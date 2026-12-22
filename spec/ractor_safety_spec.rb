# frozen_string_literal: true

require_relative "spec_helper"

RSpec.describe "Ractor safety" do
  def ractor_value(ractor)
    ractor.respond_to?(:value) ? ractor.value : ractor.take
  end

  around do |example|
    previous_adapter = Lutaml::Model::Config.xml_adapter_type
    Lutaml::Model::Config.xml_adapter_type = :leptris
    example.run
  ensure
    Lutaml::Model::Config.xml_adapter_type = previous_adapter
  end

  before do
    skip "Ractor is required" unless defined?(Ractor) && Ractor.respond_to?(:new)
  end

  it "parses MathML in a worker Ractor" do
    xml = '<math xmlns="http://www.w3.org/1998/Math/MathML">' \
          '<mfrac><mi>a</mi><mi>b</mi></mfrac></math>'
    expected = Mml.parse(xml, version: 4)

    actual = ractor_value(Ractor.new(xml) do |input|
      document = Mml.parse(input, version: 4)
      [document.class.name, document.to_xml]
    end)

    expect(actual).to eq([expected.class.name, expected.to_xml])
  end
end
