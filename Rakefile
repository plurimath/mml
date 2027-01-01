# frozen_string_literal: true

require "bundler/gem_tasks"
require "rubygems/package_task"
require "rspec/core/rake_task"

RSpec::Core::RakeTask.new(:spec)

require "rubocop/rake_task"
RuboCop::RakeTask.new

# Spec preparation tasks
namespace :spec do
  desc "Preprocess MathML fixture files to clean them"
  task :preprocess_fixtures do
    load "spec/tasks/preprocess_fixtures.rb"
  end

  desc "Validate cleaned fixtures against XSD schemas"
  task :validate_cleaned_fixtures do
    load "spec/tasks/validate_cleaned_fixtures.rb"
  end

  desc "Prepare spec fixtures (preprocess + validate)"
  task prepare: %i[preprocess_fixtures validate_cleaned_fixtures]
end

# The default task stays on the pure-Ruby suite (the Cimas rake workflow
# runs `bundle exec rake` on runners without the Rust setup); the native
# extension's `compile` task (rakelib/compile.rake) builds for the running
# Ruby into lib/mml and is a no-op without a Rust toolchain.
task default: %i[spec rubocop]

namespace :gem do
  desc "Build source gem (compile on install)"
  task "native:any" do
    sh "rake gem:platform:any gem"
  end

  desc "Define the gem task to build on any platform (compile on install)"
  task "platform:any" do
    spec = Gem::Specification.load("mml.gemspec").dup
    task = Gem::PackageTask.new(spec)
    task.define
  end
end
