# frozen_string_literal: true

require_relative "lib/mml/version"

Gem::Specification.new do |spec|
  spec.name = "mml"
  spec.version = Mml::VERSION
  spec.authors = ["Ribose Inc."]
  spec.email = ["open.source@ribose.com"]

  spec.summary = "MathML parser by Plurimath."
  spec.description = <<~DESCRIPTION
    MathML parser and builder used in Plurimath. The native tier is the
    mml-rs crate through a magnus extension; the pure-Ruby lutaml model
    remains the default path when the extension is absent.
  DESCRIPTION

  spec.homepage = "https://github.com/plurimath/mml"
  spec.license = "BSD-2-Clause"

  spec.required_ruby_version = Gem::Requirement.new(">= 3.0.0")

  # What the gem reads at run time, its documentation, the extension the
  # ruby-platform gem compiles on install, and the Rust manifests that
  # build pins.
  local_context = %w[AGENTS.md CLAUDE.md .codex-context .codex .claude]
  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    native = Dir["ext/mml_native/src/**/*.rs"] +
      %w[ext/mml_native/Cargo.toml ext/mml_native/build.rs
         ext/mml_native/extconf.rb Cargo.toml Cargo.lock]
    tracked = `git ls-files -z`.split("\x0").reject do |f|
      f.match?(%r{^(test|spec|features)/}) || (f.split("/") & local_context).any?
    end
    (tracked + native).uniq.select { |f| File.file?(f) }
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Rust extension
  spec.extensions = ["ext/mml_native/extconf.rb"]

  spec.add_dependency "lutaml", "~> 0.12.53"
  spec.add_dependency "moxml", "~> 0.6.1"
  # Required for the Rust extension
  spec.add_dependency "rb_sys", "~> 0.9.39"
  spec.metadata["rubygems_mfa_required"] = "true"
end
