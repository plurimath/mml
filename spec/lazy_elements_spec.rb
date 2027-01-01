# frozen_string_literal: true

require "spec_helper"
require "json"
require "open3"
require "rbconfig"

# rubocop:disable-next RSpec/DescribeClass
RSpec.describe "Mml lazy element registration" do
  # rubocop:disable RSpec/ExampleLength, RSpec/MultipleExpectations
  def run_ruby(script)
    lib = File.expand_path("../lib", __dir__)
    stdout, stderr, status = Open3.capture3(
      RbConfig.ruby, "-I", lib, "-e", script
    )
    raise "ruby failed:\n#{stderr}" unless status.success?

    stdout
  end

  def skip_unless_lazy
    skip "lazy registration requires Ruby >= 3.4 (worker Ractor autoload)" unless
      Mml::LazyElements.worker_autoload?
  end

  def version_files(version)
    run_ruby(<<~RUBY)
      require "mml"
      require "json"
      Mml::V#{version}
      puts JSON.generate(
        $LOADED_FEATURES.grep(%r{/lib/mml/v#{version}/})
          .map { |f| File.basename(f) }.sort
      )
    RUBY
  end

  it "loads no element classes when a version module loads" do
    skip_unless_lazy
    files = JSON.parse(version_files("3"))
    expect(files).to eq(["configuration.rb"])
  end

  it "registers element classes eagerly where workers cannot autoload" do
    skip "only applies where a worker Ractor cannot autoload" if
      Mml::LazyElements.worker_autoload?

    files = JSON.parse(version_files("3"))
    expect(files).to include("math.rb", "mrow.rb", "arith.rb", "calculus.rb")
  end

  it "loads only its own class file when an element class is referenced" do
    skip_unless_lazy
    out = run_ruby(<<~RUBY)
      require "mml"
      require "json"
      klass = Mml::V3::Math
      puts JSON.generate(
        klass: klass.name,
        files: $LOADED_FEATURES.grep(%r{/lib/mml/v3/})
          .map { |f| File.basename(f) }.sort
      )
    RUBY

    result = JSON.parse(out)
    expect(result["klass"]).to eq("Mml::V3::Math")
    # Math includes its schema content model (Base::ContentModels::MathRoot)
    # rather than inheriting CommonElements (mml#106), so common_elements.rb
    # is not loaded with it.
    expect(result["files"]).to eq(
      %w[configuration.rb math.rb],
    )
  end

  it "loads no element classes when the built-in context is rebuilt" do
    skip_unless_lazy
    files = JSON.parse(run_ruby(<<~RUBY))
      require "mml"
      require "json"
      Mml::V3::Configuration.populate_context!
      puts JSON.generate(
        $LOADED_FEATURES.grep(%r{/lib/mml/v3/})
          .map { |f| File.basename(f) }.sort
      )
    RUBY

    expect(files).to eq(["configuration.rb"])
  end

  it "loads only the classes a small document references" do
    skip_unless_lazy
    out = run_ruby(<<~RUBY)
      require "mml"
      require "json"
      xml = '<math xmlns="http://www.w3.org/1998/Math/MathML">' \
            '<mi>x</mi></math>'
      math = Mml::V3.parse(xml)
      puts JSON.generate(
        root: math.class.name,
        child: math.mi_value.first.class.name,
        round_trip: math.to_xml.include?("<mi>x</mi>"),
        files: $LOADED_FEATURES.grep(%r{/lib/mml/v3/})
          .map { |f| File.basename(f) }.sort
      )
    RUBY

    result = JSON.parse(out)
    expect(result["root"]).to eq("Mml::V3::Math")
    expect(result["child"]).to eq("Mml::V3::Mi")
    expect(result["round_trip"]).to be(true)
    expect(result["files"]).to eq(
      %w[configuration.rb math.rb mi.rb],
    )
  end

  it "loads only referenced classes for every version" do
    skip_unless_lazy
    {
      2 => "Mml::V2::Mi",
      3 => "Mml::V3::Mi",
      4 => "Mml::V4::Mi",
    }.each do |version, mi_class|
      out = run_ruby(<<~RUBY)
        require "mml"
        require "json"
        xml = '<math xmlns="http://www.w3.org/1998/Math/MathML">' \
              '<mi>x</mi></math>'
        math = Mml.parse(xml, version: #{version})
        puts JSON.generate(
          root: math.class.name,
          child: math.mi_value.first.class.name,
          files: $LOADED_FEATURES.grep(%r{/lib/mml/v#{version}/})
            .map { |f| File.basename(f) }.sort
        )
      RUBY

      result = JSON.parse(out)
      expect(result["root"]).to eq("Mml::V#{version}::Math")
      expect(result["child"]).to eq(mi_class)
      expect(result["files"]).to include("math.rb", "mi.rb")
      expect(result["files"]).not_to include("mrow.rb", "mfrac.rb", "arith.rb")
    end
  end

  it "loads the element classes a larger document references, and no others" do
    skip_unless_lazy
    out = run_ruby(<<~RUBY)
      require "mml"
      require "json"
      xml = <<~XML
        <math xmlns="http://www.w3.org/1998/Math/MathML">
          <mrow>
            <mfrac><mrow><msup><mi>x</mi><mn>2</mn></msup><mo>+</mo><mn>1</mn></mrow>
              <mrow><msqrt><mi>y</mi></msqrt><mo>&#x2212;</mo><mroot><mi>z</mi><mn>3</mn></mroot></mrow></mfrac>
            <msqrt><mroot><mi>a</mi><mn>5</mn></mroot></msqrt>
            <msub><mi>b</mi><mn>1</mn></msub><munderover><mo>&#x2211;</mo><mrow><mi>i</mi><mo>=</mo><mn>0</mn></mrow><mi>n</mi></munderover>
            <mtable><mtr><mtd><mi>c</mi></mtd><mtd><mo>&#x2264;</mo><mi>d</mi></mtd></mtr></mtable>
            <mtext>hello</mtext><mspace width="1em"/><mphantom><mi>p</mi></mphantom>
            <menclose notation="box"><mi>q</mi></menclose><mpadded><mi>r</mi></mpadded>
          </mrow>
        </math>
      XML
      math = Mml::V3.parse(xml)
      puts JSON.generate(
        round_trip: math.to_xml.include?("<mfrac>"),
        files: $LOADED_FEATURES.grep(%r{/lib/mml/v3/})
          .map { |f| File.basename(f) }.sort
      )
    RUBY

    result = JSON.parse(out)
    expect(result["round_trip"]).to be(true)
    expect(result["files"]).to include(
      "mrow.rb", "mfrac.rb", "msqrt.rb", "mroot.rb", "msub.rb",
      "munderover.rb", "mtable.rb", "mtr.rb", "mtd.rb", "mtext.rb",
      "mspace.rb", "mphantom.rb", "menclose.rb", "mpadded.rb"
    )
    expect(result["files"]).not_to include(
      "arith.rb", "calculus.rb", "logic.rb", "sets.rb",
      "elementary_functions.rb", "vector_calculus.rb"
    )
  end

  it "resolves a lazy element type to its real class on first use" do
    skip_unless_lazy
    out = run_ruby(<<~RUBY)
      require "mml"
      require "json"
      before = Mml::V3::Configuration.context.registry.lookup(:mi)
      real = Mml::V3::Mi
      after = Mml::V3::Configuration.context.registry.lookup(:mi)
      puts JSON.generate(
        stand_in_name: before.name,
        stand_in_is_class: before.is_a?(Class),
        real_name: real.name,
        after_is_real: after.equal?(real),
        resolved_is_real: before.resolve_lazy!.equal?(real),
        registered_count:
          Mml::Context.current.state(Mml::V3::Configuration)[:registered_models].size,
        registration_count:
          Mml::V3::MODEL_REGISTRATIONS.size
      )
    RUBY

    result = JSON.parse(out)
    expect(result["stand_in_name"]).to eq("Mml::V3::Mi")
    expect(result["stand_in_is_class"]).to be(true)
    expect(result["real_name"]).to eq("Mml::V3::Mi")
    expect(result["after_is_real"]).to be(true)
    expect(result["resolved_is_real"]).to be(true)
    expect(result["registered_count"]).to eq(result["registration_count"])
  end

  it "loads fresh element classes inside a worker Ractor" do
    skip_unless_lazy
    out = run_ruby(<<~RUBY)
      require "mml"
      require "json"
      Lutaml::Model::Config.configure { |c| c.xml_adapter_type = :leptris }
      tiny = '<math xmlns="http://www.w3.org/1998/Math/MathML">' \
             '<mi>x</mi></math>'
      rich = '<math xmlns="http://www.w3.org/1998/Math/MathML">' \
             '<mfrac><msqrt><mi>a</mi></msqrt>' \
             '<mrow><mn>1</mn><mo>+</mo><mtext>b</mtext></mrow>' \
             '</mfrac></math>'
      Mml::V3.parse(tiny)
      before = $LOADED_FEATURES.grep(%r{/lib/mml/v3/}).size
      worker = Ractor.new(rich) do |input|
        doc = Mml::V3.parse(input)
        [doc.class.name,
         doc.mfrac_value.first.class.name,
         doc.mfrac_value.first.msqrt_value.first.class.name,
         doc.to_xml]
      end
      result = worker.respond_to?(:value) ? worker.value : worker.take
      expected = Mml::V3.parse(rich).to_xml
      puts JSON.generate(
        result: result,
        matches_main: result[3] == expected,
        worker_loaded: result[1] == "Mml::V3::Mfrac" &&
          result[2] == "Mml::V3::Msqrt",
        before_files: before
      )
    RUBY

    result = JSON.parse(out)
    expect(result["matches_main"]).to be(true)
    expect(result["worker_loaded"]).to be(true)
    expect(result["result"].first(3)).to eq(
      ["Mml::V3::Math", "Mml::V3::Mfrac", "Mml::V3::Msqrt"],
    )
    expect(result["before_files"]).to eq(3)
  end

  it "loads every V3 element class through its lazy registration" do
    out = run_ruby(<<~RUBY)
      require "mml"
      require "json"
      mismatches = []
      Mml::V3::MODEL_REGISTRATIONS.each do |id, constant_name|
        type = Mml::V3::Configuration.context.registry.lookup(id)
        type.resolve_lazy! if type.respond_to?(:resolve_lazy!)
        klass = Mml::V3.const_get(constant_name, false)
        expected = "Mml::V3::\#{constant_name}"
        mismatches << [id, klass.name, expected] unless
          klass.is_a?(Class) && klass.name == expected
      end
      puts JSON.generate(
        mismatches: mismatches,
        loaded: Mml::V3::MODEL_REGISTRATIONS.all? do |id, _|
          Mml::V3::Configuration.context.registry.lookup(id).is_a?(Class)
        end
      )
    RUBY

    result = JSON.parse(out)
    expect(result["mismatches"]).to be_empty
    expect(result["loaded"]).to be(true)
  end
  # rubocop:enable RSpec/ExampleLength, RSpec/MultipleExpectations
end
