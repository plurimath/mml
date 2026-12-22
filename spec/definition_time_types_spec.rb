# frozen_string_literal: true

require "spec_helper"
require "open3"
require "rbconfig"

# rubocop:disable-next RSpec/SpecFilePathFormat
RSpec.describe Mml::DefinitionTimeTypes do
  let(:default_context) do
    Lutaml::Model::GlobalContext.context(:default)
  end

  let(:default_registry) { default_context.registry }

  describe ".with_element_placeholders" do
    it "resolves the element ids only for the duration of the block" do
      expect(default_registry.registered?(:mi)).to be(false)

      resolved = nil
      described_class.with_element_placeholders([:mi]) do
        resolved = Lutaml::Model::GlobalContext.resolver.resolve(
          :mi, default_context, materialize: false
        )
      end

      expect(resolved).to be(described_class::ElementPlaceholder)
      expect(default_registry.registered?(:mi)).to be(false)
    end

    it "removes the placeholders when the block raises" do
      expect do
        described_class.with_element_placeholders([:mi]) { raise "boom" }
      end.to raise_error("boom")

      expect(default_registry.registered?(:mi)).to be(false)
    end

    it "leaves entries already present in the default context alone" do
      # :int is a built-in type in the default context, and also an element id.
      before = default_registry.lookup(:int)

      described_class.with_element_placeholders([:int]) do
        expect(default_registry.lookup(:int)).to be(before)
      end

      expect(default_registry.lookup(:int)).to be(before)
    end

    it "does not leave the placeholder resolvable through the resolver cache" do
      described_class.with_element_placeholders([:mrow]) do
        expect(
          Lutaml::Model::GlobalContext.resolver.resolve(:mrow, default_context),
        ).to be(described_class::ElementPlaceholder)
      end

      expect(
        Lutaml::Model::GlobalContext.resolver.resolvable?(:mrow, default_context),
      ).to be(false)
    end

    context "when lutaml defines GlobalContext.publish_snapshot!" do
      it "republishes the snapshot after removing the placeholders" do
        global_context = Lutaml::Model::GlobalContext
        allow(global_context).to receive(:respond_to?).and_call_original
        allow(global_context).to receive(:respond_to?)
          .with(:publish_snapshot!).and_return(true)
        allow(global_context).to receive(:publish_snapshot!) do
          expect(default_registry.registered?(:mi)).to be(false)
        end

        described_class.with_element_placeholders([:mi]) { nil }

        expect(global_context).to have_received(:publish_snapshot!).once
      end
    end

    context "when lutaml does not define GlobalContext.publish_snapshot!" do
      it "removes the placeholders without raising" do
        allow(Lutaml::Model::GlobalContext).to receive(:respond_to?)
          .and_call_original
        allow(Lutaml::Model::GlobalContext).to receive(:respond_to?)
          .with(:publish_snapshot!).and_return(false)

        expect do
          described_class.with_element_placeholders([:mi]) { nil }
        end.not_to raise_error

        expect(default_registry.registered?(:mi)).to be(false)
      end
    end
  end

  describe "loading the version models" do
    # rubocop:disable-next RSpec/ExampleLength
    it "does not raise UnknownTypeError while the models load" do
      # Model classes load once per process, so observe the load in a fresh
      # process: count every type resolution that raises UnknownTypeError.
      script = <<~RUBY
        require "mml"

        $resolve_calls = 0
        $unknown_type_errors = 0

        module Lutaml
          module Model
            class CachedTypeResolver
              alias_method :mml_spec_original_resolve, :resolve

              def resolve(name, context, materialize: true)
                $resolve_calls += 1
                mml_spec_original_resolve(name, context, materialize: materialize)
              rescue UnknownTypeError
                $unknown_type_errors += 1
                raise
              end
            end
          end
        end

        Mml::V2
        Mml::V3
        Mml::V4

        puts "resolve_calls=\#{$resolve_calls}"
        puts "unknown_type_errors=\#{$unknown_type_errors}"
      RUBY

      lib = File.expand_path("../lib", __dir__)
      stdout, stderr, status = Open3.capture3(
        RbConfig.ruby, "-I", lib, "-e", script
      )

      expect(status).to be_success, stderr
      expect(stdout[/unknown_type_errors=(\d+)/, 1]).to eq("0")
      # The hook must have observed the definition-time lookups.
      expect(stdout[/resolve_calls=(\d+)/, 1].to_i).to be > 1000
    end

    it "leaves no placeholder entries in the default context" do
      Mml::V2
      Mml::V3
      Mml::V4

      expect(default_registry.registered?(:mi)).to be(false)
      expect(default_registry.registered?(:"annotation-xml")).to be(false)
      expect(default_registry.registered?(:mrow)).to be(false)
    end
  end

  describe "version registration tables" do
    it "lists exactly the ids each version registers" do
      {
        Mml::V2 => :v2,
        Mml::V3 => :v3,
        Mml::V4 => :v4,
      }.each do |version, label|
        registry = Lutaml::Model::GlobalContext.context(
          version::Configuration.context_id,
        ).registry

        expect(version::MODEL_REGISTRATIONS.map(&:first).sort)
          .to match_array(registry.names),
              "#{label} MODEL_REGISTRATIONS disagree with its context registry"
      end
    end
  end
end
