# frozen_string_literal: true

# CPU-time microbenchmark for repeated small MathML formulas.
#
# Measures Mml::V{2,3,4}::Math.from_xml and #to_xml in process CPU time
# (Process::CLOCK_PROCESS_CPUTIME_ID), which stays stable while the machine is
# loaded, and prints the median of several samples per case.
#
#   bundle exec ruby scripts/benchmark_formulas.rb [samples] [iterations]

require "mml"

SAMPLES = (ARGV[0] || 5).to_i
ITERATIONS = (ARGV[1] || 100).to_i
NAMESPACE = 'xmlns="http://www.w3.org/1998/Math/MathML"'
FORMULAS = {
  "fraction" =>
    "<math #{NAMESPACE}><mfrac><mrow><mi>a</mi><mo>+</mo><mi>b</mi></mrow>" \
    "<mrow><mi>c</mi><mo>−</mo><mi>d</mi></mrow></mfrac></math>",
  "scripts" =>
    "<math #{NAMESPACE}><msup><mi>x</mi><mn>2</mn></msup><mo>+</mo>" \
    "<msub><mi>G</mi><mn>1</mn></msub></math>",
  "root" =>
    "<math #{NAMESPACE}><msqrt><mrow><msup><mi>x</mi><mn>2</mn></msup>" \
    "<mo>+</mo><msup><mi>y</mi><mn>2</mn></msup></mrow></msqrt></math>",
}.freeze

def cpu_time
  Process.clock_gettime(Process::CLOCK_PROCESS_CPUTIME_ID)
end

def measure(label, iterations, &block)
  10.times(&block)
  samples = Array.new(SAMPLES) do
    start = cpu_time
    iterations.times(&block)
    (cpu_time - start) * 1000.0 / iterations
  end.sort
  format("%<label>-34s median %<median>.4f ms  (min %<min>.4f)",
         label: label, median: samples[samples.size / 2], min: samples.first)
end

puts "Ruby #{RUBY_VERSION}, mml #{Mml::VERSION}"
[
  ["V3", Mml::V3, :mml_v3],
  ["V4", Mml::V4, :mml_v4],
  ["V2", Mml::V2, :mml_v2],
].each do |name, version, register|
  FORMULAS.each do |label, xml|
    model = version::Math.from_xml(xml, register: register)
    from_xml = measure("#{name} from_xml #{label}", ITERATIONS) do
      version::Math.from_xml(xml, register: register)
    end
    puts from_xml
    puts measure("#{name} to_xml   #{label}", ITERATIONS) { model.to_xml }
  end
end
