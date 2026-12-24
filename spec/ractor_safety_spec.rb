# frozen_string_literal: true

require_relative "spec_helper"

# rubocop:disable-next RSpec/DescribeClass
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
    xml = "<math xmlns=\"http://www.w3.org/1998/Math/MathML\">" \
          "<mfrac><mi>a</mi><mi>b</mi></mfrac></math>"
    expected = Mml.parse(xml, version: 4)

    actual = ractor_value(Ractor.new(xml) do |input|
      document = Mml.parse(input, version: 4)
      [document.class.name, document.to_xml]
    end)

    expect(actual).to eq([expected.class.name, expected.to_xml])
  end

  it "scopes Context.with and restores the previous context" do
    other = Mml::Context.new
    scoped = Mml::Context.with(other) { Mml::Context.current }

    expect([scoped, Mml::Context.current])
      .to eq([other, Mml::Context.default])
  end

  it "seeds a worker Context with the published registrations" do
    actual = ractor_value(Ractor.new do
      [
        Mml::Context.current.state(Mml::V4::Configuration)[:registered_models].size,
        Mml::Context.current.state(Mml::V4)[:models_registered],
      ]
    end)

    expect(actual[0]).to be > 0
    expect(actual[1]).to be(true)
  end

  it "keeps thread-local state to the Context's own scope" do
    Mml.parse('<math xmlns="http://www.w3.org/1998/Math/MathML"><mi>x</mi></math>', version: 4)

    expect(Thread.current.keys.grep(/mml/)).to be_empty
  end

  it "shares the version registration tables as read-only content" do
    versions = [Mml::V2, Mml::V3, Mml::V4]
    expected = versions.map { |version| version::MODEL_REGISTRATIONS.size }

    actual = ractor_value(Ractor.new(versions) do |loaded|
      loaded.map { |version| version::MODEL_REGISTRATIONS.size }
    end)

    expect(actual).to eq(expected)
  end

  def unresolved_autoloads(root)
    unresolved = []
    visited = {}
    walk = lambda do |mod|
      next if visited.key?(mod)

      visited[mod] = true
      mod.constants(false).sort.each do |name|
        value = begin
          mod.const_get(name, false)
        rescue NameError, LoadError => e
          unresolved << "#{mod}::#{name} (#{e.class})"
          next
        end
        walk.call(value) if value.is_a?(Module) && value.name.to_s.start_with?("Mml::")
      end
    end
    walk.call(root)
    unresolved
  end

  it "resolves every autoload entry to the constant it names" do
    expect(unresolved_autoloads(Mml)).to be_empty
  end
end
