# frozen_string_literal: true

require "spec_helper"
require "nokogiri"

# Reads the MathML 3 XSD content models (schemas/mathml3/) and answers which
# concrete child element names each element admits. The specs use it to check
# the gem's mappings against the schema itself, not against a second copy of
# the expected lists.
module Mathml3SchemaContent
  XSD = "http://www.w3.org/2001/XMLSchema"
  DIRECTORY = File.expand_path("../../schemas/mathml3", __dir__)
  FILES = [
    ["common", "mathml3-common.xsd"],
    ["presentation", "mathml3-presentation.xsd"],
    ["content", "mathml3-content.xsd"],
    ["strict", "mathml3-strict-content.xsd"],
  ].freeze

  module_function

  def local(name)
    name&.split(":")&.last
  end

  def load_tables
    tables = { "element" => {}, "group" => {}, "complexType" => {} }
    FILES.each do |origin, filename|
      doc = Nokogiri::XML(File.read(File.join(DIRECTORY, filename)))
      doc.root.element_children.each do |child|
        load_child(tables, child, origin)
      end
    end
    tables
  end

  def load_child(tables, child, origin)
    return unless child.namespace&.href == XSD

    name = child["name"]
    table = tables[child.name]
    return unless name && table
    return if kept_from_strict?(table, name, origin)

    table[name] = [child, origin]
  end

  def kept_from_strict?(table, name, origin)
    table.key?(name) &&
      (table[name][1] == "strict" || origin == "strict")
  end

  TABLES = load_tables
  ELEMS = TABLES["element"]
  GROUPS = TABLES["group"]
  COMPLEX_TYPES = TABLES["complexType"]
  CONCRETE = ELEMS.reject { |_, (node, _)| node["abstract"] == "true" }
    .keys.freeze
  SUBSTITUTES = Hash.new { |hash, key| hash[key] = [] }
  ELEMS.each do |name, (node, _)|
    head = local(node["substitutionGroup"])
    SUBSTITUTES[head] << name if head
  end

  def expand(name, seen = [])
    return [] if seen.include?(name)

    SUBSTITUTES[name].flat_map do |sub|
      [sub] + expand(sub, seen + [name])
    end
  end

  def concrete_substitutes(name)
    expand(name).select { |sub| CONCRETE.include?(sub) }
  end

  def visit(node, out, seen_groups)
    case node.name
    when "element" then visit_element(node, out)
    when "group" then visit_group(node, out, seen_groups)
    when "any" then out << "__ANY__"
    when "complexContent"
      visit_complex_content(node, out, seen_groups)
    else visit_children(node, out, seen_groups)
    end
  end

  def visit_element(node, out)
    target = local(node["ref"]) || node["name"]
    inline = node["ref"].nil?
    if CONCRETE.include?(target) ||
        (inline && node["abstract"] != "true")
      out << target
    end
    out.concat(concrete_substitutes(target))
  end

  def visit_group(node, out, seen_groups)
    ref = local(node["ref"])
    return visit_children(node, out, seen_groups) unless ref
    return if seen_groups.include?(ref)

    seen_groups << ref
    if GROUPS.key?(ref)
      visit_children(GROUPS[ref][0], out, seen_groups)
    elsif ELEMS.key?(ref)
      visit_element(ELEMS[ref][0], out)
    end
  end

  def visit_children(node, out, seen_groups)
    node.element_children.each { |child| visit(child, out, seen_groups) }
  end

  def visit_complex_content(node, out, seen_groups)
    ext = node.element_children.find { |c| c.name == "extension" }
    visit_base(local(ext && ext["base"]), out, seen_groups)
    visit_children(node, out, seen_groups)
  end

  def visit_base(base, out, seen_groups)
    return unless base

    if COMPLEX_TYPES.key?(base)
      visit(COMPLEX_TYPES[base][0], out, seen_groups)
    elsif ELEMS.key?(base)
      visit_children(ELEMS[base][0], out, seen_groups)
    end
  end

  def allowed(tag)
    node = ELEMS.dig(tag, 0)
    return nil unless node

    complex_type = node.element_children.find { |c| c.name == "complexType" }
    return allowed_children(complex_type) if complex_type

    allowed_from_substitution_head(node)
  end

  def allowed_from_substitution_head(node)
    head = local(node["substitutionGroup"])
    return nil unless head

    source = ELEMS[head] || COMPLEX_TYPES[head]
    return nil unless source

    ELEMS.key?(head) ? allowed(head) : allowed_children(source[0])
  end

  def allowed_children(node)
    out = []
    visit_children(node, out, [])
    out.uniq
  end
end

CONTENT_MODEL_NAMESPACE = Mml::Base::ContentModels
CONTENT_MODEL_V3_UNIVERSE = CONTENT_MODEL_NAMESPACE::UNIVERSES.fetch(:mml_v3).freeze
CONTENT_MODEL_V4_UNIVERSE = CONTENT_MODEL_NAMESPACE::UNIVERSES.fetch(:mml_v4).freeze
# The mfraction element is an mml extension outside every W3C schema and
# stays admitted wherever Mml::CommonElements admitted it.
CONTENT_MODEL_EXTENSIONS = %w[mfraction].freeze
# Back-compat children the gem's own specs place directly under `math`
# (spec/mml/*/mglyph_spec.rb) or `mstack` (spec/mml/v4/mscarry_spec.rb)
# although the schema keeps them in token elements and mscarries.
CONTENT_MODEL_BACK_COMPAT = {
  "math" => %w[mglyph msgroup],
  "mstack" => %w[mscarry],
  "msgroup" => %w[mscarry],
  "mlongdiv" => %w[mscarry],
}.freeze
# Pre-existing hand-written child lists (Base::Content::Ci, Csymbol) that
# admit `none`; not part of the content-model declarations.
CONTENT_MODEL_PREEXISTING = {
  "ci" => %w[none],
  "csymbol" => %w[none],
}.freeze
# Each model constant against the schema content model it declares:
# the XSD element whose content model it is, plus the tags the gem adds.
CONTENT_MODEL_SCHEMAS = {
  MATH_EXPRESSION: ["math", []],
  MATH_ROOT: ["math", %w[mglyph msgroup]],
  MATH_EXPRESSION_NONE: ["mmultiscripts", []],
  MATH_EXPRESSION_NONE_CARRY: ["mscarries", []],
  STACK_EXPRESSION: ["mstack", %w[mscarry]],
  CONTENT_EXPRESSION: ["condition", []],
  APPLY_CONTENT: ["apply", []],
  LAMBDA_CONTENT: ["lambda", []],
  SEMANTICS_CONTENT: ["math", %w[annotation annotation-xml]],
  BVAR_CONTENT: ["bvar", []],
  PIECEWISE_CONTENT: ["piecewise", []],
}.freeze

# rubocop:disable-next RSpec/DescribeClass
RSpec.describe "Mml content models" do
  def schema_children(tag)
    Mathml3SchemaContent.allowed(tag) - ["__ANY__"]
  end

  def allowed_children_for(tag, register)
    base = if tag == "a"
             schema_children("math") + ["a"]
           else
             Mathml3SchemaContent.allowed(tag)
           end
    return nil if base.nil?
    return :any if base.include?("__ANY__")

    back_compat = CONTENT_MODEL_BACK_COMPAT.fetch(tag, []) +
      CONTENT_MODEL_EXTENSIONS
    back_compat += ["a"] if register == :mml_v4
    base + CONTENT_MODEL_PREEXISTING.fetch(tag, []) + back_compat
  end

  def check_class(klass, register, offenders)
    return unless klass.is_a?(Class) && klass < Lutaml::Model::Serializable

    extra = unexpected_children(klass, register)
    offenders[klass.name] = extra if extra
  end

  def unexpected_children(klass, register)
    mapping = klass.mappings_for(:xml, register)
    allowed = allowed_children_for(mapping.root_element, register)
    return nil if allowed.nil? || allowed == :any

    extra = mapping.elements(register).map { |r| r.name.to_s } - allowed
    extra.empty? ? nil : extra
  end

  describe "content-model constants against the MathML 3 schema" do
    it "evaluates the MathML 3 XSD content models" do
      expect(schema_children("mrow").size).to eq(168)
      expect(schema_children("apply").size).to eq(146)
      expect(schema_children("annotation")).to be_empty
    end

    it "reports open content models as __ANY__" do
      expect(Mathml3SchemaContent.allowed("annotation-xml")).to include("__ANY__")
    end

    it "declares exactly the schema children per model" do
      mismatches = CONTENT_MODEL_SCHEMAS.reject do |name, (tag, extra)|
        expected = ((schema_children(tag) + extra + CONTENT_MODEL_EXTENSIONS).uniq &
          CONTENT_MODEL_V3_UNIVERSE).to_set
        actual = CONTENT_MODEL_NAMESPACE.const_get(name).to_set &
          CONTENT_MODEL_V3_UNIVERSE.to_set
        actual == expected
      end

      expect(mismatches.keys).to be_empty
    end

    it "declares no children for the no-children model" do
      expect(CONTENT_MODEL_NAMESPACE::NO_CHILDREN).to be_empty
    end

    it "includes the MathML 4 <a> element in the MathExpression models" do
      models = %i[MATH_EXPRESSION MATH_ROOT STACK_EXPRESSION]
      included = models.all? { |m| CONTENT_MODEL_NAMESPACE.const_get(m).include?("a") }
      expect(included).to be(true)
    end

    it "carries V4-only children only in the V4 universe" do
      expect(CONTENT_MODEL_V4_UNIVERSE - CONTENT_MODEL_V3_UNIVERSE).to eq(["a"])
    end
  end

  describe "version universes" do
    [
      ["V2", Mml::V2, :mml_v2],
      ["V3", Mml::V3, :mml_v3],
      ["V4", Mml::V4, :mml_v4],
    ].each do |label, version, register|
      it "matches the #{label} CommonElements child set and order" do
        mapping = version::CommonElements.mappings_for(:xml, register)
        names = mapping.elements(register).map { |rule| rule.name.to_s }

        expect(names).to eq(CONTENT_MODEL_NAMESPACE::UNIVERSES.fetch(register))
      end
    end
  end

  describe "element classes against the MathML 3 schema" do
    [
      ["V2", Mml::V2, :mml_v2],
      ["V3", Mml::V3, :mml_v3],
      ["V4", Mml::V4, :mml_v4],
    ].each do |label, version, register|
      it "maps only schema-allowed child elements on every #{label} class" do
        offenders = {}
        version.constants.sort.each do |constant|
          check_class(version.const_get(constant), register, offenders)
        end

        expect(offenders).to be_empty
      end
    end
  end

  describe "narrowed container mappings" do
    it "narrows V3 presentation containers to the MathExpression set" do
      sizes = %w[Math Mrow Mfrac Mstyle Mtd].to_h do |name|
        [name, Mml::V3.const_get(name).mappings_for(:xml, :mml_v3)
          .elements(:mml_v3).size]
      end

      expect(sizes).to eq(
        "Math" => 171, "Mrow" => 169, "Mfrac" => 169, "Mstyle" => 169,
        "Mtd" => 169
      )
    end

    it "narrows V4 presentation containers to the MathExpression set" do
      sizes = %w[Math Mrow Mfrac Mstyle Mtd A].to_h do |name|
        [name, Mml::V4.const_get(name).mappings_for(:xml, :mml_v4)
          .elements(:mml_v4).size]
      end

      expect(sizes).to eq(
        "Math" => 172, "Mrow" => 170, "Mfrac" => 170, "Mstyle" => 170,
        "Mtd" => 170, "A" => 170
      )
    end

    it "makes Ms a token element with only mglyph and malignmark children" do
      names = Mml::V3::Ms.mappings_for(:xml, :mml_v3).elements(:mml_v3)
        .map(&:name)

      expect(names).to contain_exactly("mglyph", "malignmark")
    end

    it "drops content-element children from token element attributes" do
      keys = Mml::V3::Ms.attributes(:mml_v3).keys

      expect(keys).not_to include(:apply_value, :mrow_value)
      expect(keys).to include(:value, :mglyph_value, :malignmark_value)
    end

    it "narrows content operators to their schema children" do
      elements = lambda do |klass|
        klass.mappings_for(:xml, :mml_v3).elements(:mml_v3).size
      end

      expect(elements.call(Mml::V3::Annotation)).to eq(0)
      expect(elements.call(Mml::V3::Bvar)).to eq(4)
      expect(elements.call(Mml::V3::Apply)).to eq(147)
    end

    it "keeps the CommonElements union base for direct subclasses" do
      union = Mml::V3::CommonElements.mappings_for(:xml, :mml_v3)
        .elements(:mml_v3).size

      expect(union).to eq(189)
    end
  end

  describe "behaviour with unmodeled children" do
    let(:ns) { 'xmlns="http://www.w3.org/1998/Math/MathML"' }

    it "round-trips a token element holding text and a glyph" do
      input = "<math #{ns}><ms>a<mglyph src=\"g.png\" alt=\"g\"/>b</ms></math>"
      math = Mml::V3.parse(input)
      ms = math.ms_value.first

      expect(ms.value).to eq(["a", "b"])
      expect(ms.mglyph_value.first.src).to eq("g.png")
      expect(math.to_xml).to be_xml_equivalent_to(input)
    end

    it "keeps a schema-valid child untyped but round-trip exact" do
      input = "<math #{ns}><mrow><mi>a</mi><degree><cn>2</cn></degree>" \
              "<mo>+</mo></mrow></math>"
      math = Mml::V3.parse(input)

      expect(Mml::V3::Mrow.attributes(:mml_v3).key?(:degree_value))
        .to be(false)
      expect(math.to_xml).to be_xml_equivalent_to(input)
    end

    it "round-trips a text annotation" do
      input = "<math #{ns}><semantics><mi>x</mi>" \
              '<annotation encoding="text/plain">a note</annotation>' \
              "</semantics></math>"
      math = Mml::V3.parse(input)

      expect(math.semantics_value.first.annotation_value.first.value)
        .to eq("a note")
      expect(math.to_xml).to be_xml_equivalent_to(input)
    end

    it "still types the back-compat math-root children" do
      input = "<math #{ns}><mglyph src=\"g.png\" alt=\"g\"/>" \
              "<msgroup><mn>1</mn></msgroup></math>"
      math = Mml::V3.parse(input)

      expect(math.mglyph_value.first.alt).to eq("g")
      expect(math.msgroup_value.first.mn_value.first.value).to eq(["1"])
    end
  end
end
