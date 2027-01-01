# frozen_string_literal: true

module Mml
  module Base
    # Child-element content models for MathML element classes.
    #
    # Every MathML element admits only the child elements its schema content
    # model allows. The classes used to inherit `Mml::CommonElements`, which
    # declares every element the gem maps (189 child rules at V3, 190 at V4)
    # on every container class, so each node walked 200+ mapping rules of
    # which a given element admits a handful. An element class now includes
    # the content-model module its schema names; the child rules it carries
    # are only the element types that model allows.
    #
    # The sets come from the W3C schemas shipped in this repository:
    #
    # * MathML 3 (`schemas/mathml3/mathml3-{presentation,content,common,
    #   strict-content}.xsd`): `MathExpression` is `ContExp |
    #   PresentationExpression | semantics` (the presentation XSD adds
    #   `MalignExpression` via the `PresentationExpression` substitution
    #   group); `ContExp` is the content vocabulary.
    # * MathML 4 (`schemas/mathml4/mathml4-{core,presentation,content,
    #   strict-content}.rnc`): `MathExpression` adds `<a>` and the content
    #   module extends it with `ContExp`.
    #
    # Tags are intersected with the version's element universe (the elements
    # a version maps as children) in that universe's declaration order, so a
    # model declares exactly the schema-allowed children the version knows,
    # in the order the rules were declared before.
    #
    # `Mml::CommonElements` keeps the union declaration: it remains the base
    # for the versioned `CommonElements` classes and for external subclasses,
    # and is no longer inherited by the element classes.
    #
    # rubocop:disable Metrics/ModuleLength
    module ContentModels
      # The child elements each version maps, in declaration order: V3 adds
      # the V3-only content elements to the shared base, V4 adds <a>.
      UNIVERSES = {
        mml_v2: %w[
          mmultiscripts maligngroup malignmark munderover semantics mscarries
          mfraction mphantom menclose mlongdiv mpadded msubsup mscarry mfenced
          msgroup mglyph mstack munder mtable mstyle mspace msline merror msrow
          mfrac mover mroot mtext msqrt none mrow msub msup mi mo mn ms maction
          apply ci cn csymbol annotation-xml bind bvar condition interval lambda
          inverse degree piecewise piece otherwise sep abs conjugate arg real
          imaginary floor ceiling quotient divide rem minus plus times power root
          max min gcd lcm sum product factorial and or xor not implies forall
          exists eq neq lt gt leq geq equivalent approx set list union intersect
          in notin notsubset notprsubset subset prsubset setdiff card
          cartesianproduct diff partialdiff int lowlimit uplimit divergence grad
          curl laplacian compose domain codomain image ident sin cos tan sec csc
          cot sinh cosh tanh sech csch coth arcsin arccos arctan arcsec arccsc
          arccot arcsinh arccosh arctanh arcsech arccsch arccoth exp ln log
          integers reals rationals naturalnumbers complexes primes exponentiale
          imaginaryi notanumber true false emptyset pi eulergamma infinity vector
          matrix matrixrow determinant transpose selector vectorproduct
          scalarproduct outerproduct mean sdev variance median mode moment
          momentabout factorof limit tendsto domainofapplication fn reln logbase
          annotation
        ].freeze,
        mml_v3: %w[
          mmultiscripts maligngroup malignmark munderover semantics mscarries
          mfraction mphantom menclose mlongdiv mpadded msubsup mscarry mfenced
          msgroup mglyph mstack munder mtable mstyle mspace msline merror msrow
          mfrac mover mroot mtext msqrt none mrow msub msup mi mo mn ms maction
          apply ci cn csymbol annotation-xml bind bvar condition interval lambda
          inverse degree piecewise piece otherwise sep abs conjugate arg real
          imaginary floor ceiling quotient divide rem minus plus times power root
          max min gcd lcm sum product factorial and or xor not implies forall
          exists eq neq lt gt leq geq equivalent approx set list union intersect
          in notin notsubset notprsubset subset prsubset setdiff card
          cartesianproduct diff partialdiff int lowlimit uplimit divergence grad
          curl laplacian compose domain codomain image ident sin cos tan sec csc
          cot sinh cosh tanh sech csch coth arcsin arccos arctan arcsec arccsc
          arccot arcsinh arccosh arctanh arcsech arccsch arccoth exp ln log
          integers reals rationals naturalnumbers complexes primes exponentiale
          imaginaryi notanumber true false emptyset pi eulergamma infinity vector
          matrix matrixrow determinant transpose selector vectorproduct
          scalarproduct outerproduct mean sdev variance median mode moment
          momentabout cbytes cerror cs factorof limit tendsto annotation fn reln
          declare share domainofapplication logbase
        ].freeze,
        mml_v4: %w[
          mmultiscripts maligngroup malignmark munderover semantics mscarries
          mfraction mphantom menclose mlongdiv mpadded msubsup mscarry mfenced
          msgroup mglyph mstack munder mtable mstyle mspace msline merror msrow
          mfrac mover mroot mtext msqrt none mrow msub msup mi mo mn ms maction
          apply ci cn csymbol annotation-xml bind bvar condition interval lambda
          inverse degree piecewise piece otherwise sep abs conjugate arg real
          imaginary floor ceiling quotient divide rem minus plus times power root
          max min gcd lcm sum product factorial and or xor not implies forall
          exists eq neq lt gt leq geq equivalent approx set list union intersect
          in notin notsubset notprsubset subset prsubset setdiff card
          cartesianproduct diff partialdiff int lowlimit uplimit divergence grad
          curl laplacian compose domain codomain image ident sin cos tan sec csc
          cot sinh cosh tanh sech csch coth arcsin arccos arctan arcsec arccsc
          arccot arcsinh arccosh arctanh arcsech arccsch arccoth exp ln log
          integers reals rationals naturalnumbers complexes primes exponentiale
          imaginaryi notanumber true false emptyset pi eulergamma infinity vector
          matrix matrixrow determinant transpose selector vectorproduct
          scalarproduct outerproduct mean sdev variance median mode moment
          momentabout a annotation cbytes cerror cs declare domainofapplication
          factorof fn limit logbase reln share tendsto
        ].freeze,
      }.freeze

      # Schema content-model child sets. `a` (MathML 4 core) and the
      # `mfraction` extension element (not in any W3C schema, kept where
      # `Mml::CommonElements` allowed it) are filtered by each universe.

      MATH_EXPRESSION = %w[
        mmultiscripts maligngroup malignmark munderover semantics mphantom
        menclose mlongdiv mpadded msubsup mfenced mstack munder mtable mstyle
        mspace merror mfrac mover mroot mtext msqrt mrow msub msup mi mo mn ms
        maction apply ci cn csymbol bind interval lambda inverse piecewise abs
        conjugate arg real imaginary floor ceiling quotient divide rem minus
        plus times power root max min gcd lcm sum product factorial and or xor
        not implies forall exists eq neq lt gt leq geq equivalent approx set
        list union intersect in notin notsubset notprsubset subset prsubset
        setdiff card cartesianproduct diff partialdiff int divergence grad curl
        laplacian compose domain codomain image ident sin cos tan sec csc cot
        sinh cosh tanh sech csch coth arcsin arccos arctan arcsec arccsc arccot
        arcsinh arccosh arctanh arcsech arccsch arccoth exp ln log integers
        reals rationals naturalnumbers complexes primes exponentiale imaginaryi
        notanumber true false emptyset pi eulergamma infinity vector matrix
        matrixrow determinant transpose selector vectorproduct scalarproduct
        outerproduct mean sdev variance median mode moment a cbytes cerror cs
        declare factorof fn limit reln share tendsto mfraction
      ].freeze

      MATH_EXPRESSION_NONE = %w[
        mmultiscripts maligngroup malignmark munderover semantics mphantom
        menclose mlongdiv mpadded msubsup mfenced mstack munder mtable mstyle
        mspace merror mfrac mover mroot mtext msqrt none mrow msub msup mi mo mn
        ms maction apply ci cn csymbol bind interval lambda inverse piecewise
        abs conjugate arg real imaginary floor ceiling quotient divide rem minus
        plus times power root max min gcd lcm sum product factorial and or xor
        not implies forall exists eq neq lt gt leq geq equivalent approx set
        list union intersect in notin notsubset notprsubset subset prsubset
        setdiff card cartesianproduct diff partialdiff int divergence grad curl
        laplacian compose domain codomain image ident sin cos tan sec csc cot
        sinh cosh tanh sech csch coth arcsin arccos arctan arcsec arccsc arccot
        arcsinh arccosh arctanh arcsech arccsch arccoth exp ln log integers
        reals rationals naturalnumbers complexes primes exponentiale imaginaryi
        notanumber true false emptyset pi eulergamma infinity vector matrix
        matrixrow determinant transpose selector vectorproduct scalarproduct
        outerproduct mean sdev variance median mode moment a cbytes cerror cs
        declare factorof fn limit reln share tendsto mfraction
      ].freeze

      MATH_EXPRESSION_NONE_CARRY = %w[
        mmultiscripts maligngroup malignmark munderover semantics mphantom
        menclose mlongdiv mpadded msubsup mscarry mfenced mstack munder mtable
        mstyle mspace merror mfrac mover mroot mtext msqrt none mrow msub msup
        mi mo mn ms maction apply ci cn csymbol bind interval lambda inverse
        piecewise abs conjugate arg real imaginary floor ceiling quotient divide
        rem minus plus times power root max min gcd lcm sum product factorial
        and or xor not implies forall exists eq neq lt gt leq geq equivalent
        approx set list union intersect in notin notsubset notprsubset subset
        prsubset setdiff card cartesianproduct diff partialdiff int divergence
        grad curl laplacian compose domain codomain image ident sin cos tan sec
        csc cot sinh cosh tanh sech csch coth arcsin arccos arctan arcsec arccsc
        arccot arcsinh arccosh arctanh arcsech arccsch arccoth exp ln log
        integers reals rationals naturalnumbers complexes primes exponentiale
        imaginaryi notanumber true false emptyset pi eulergamma infinity vector
        matrix matrixrow determinant transpose selector vectorproduct
        scalarproduct outerproduct mean sdev variance median mode moment a
        cbytes cerror cs declare factorof fn limit reln share tendsto mfraction
      ].freeze

      # `math` root: MathExpression plus `mglyph` and `msgroup`. The schema
      # keeps both outside MathExpression (mglyph is a token child, msgroup an
      # mstack child), but the gem's mglyph and ordered-content specs place
      # them directly under `math` and read them as typed children
      # (spec/mml/*/mglyph_spec.rb, spec/mml/ordered_content_spec.rb), so the
      # root keeps admitting them.
      MATH_ROOT = %w[
        mmultiscripts maligngroup malignmark munderover semantics mfraction
        mphantom menclose mlongdiv mpadded msubsup mfenced msgroup mglyph mstack
        munder mtable mstyle mspace merror mfrac mover mroot mtext msqrt mrow
        msub msup mi mo mn ms maction apply ci cn csymbol bind interval lambda
        inverse piecewise abs conjugate arg real imaginary floor ceiling
        quotient divide rem minus plus times power root max min gcd lcm sum
        product factorial and or xor not implies forall exists eq neq lt gt leq
        geq equivalent approx set list union intersect in notin notsubset
        notprsubset subset prsubset setdiff card cartesianproduct diff
        partialdiff int divergence grad curl laplacian compose domain codomain
        image ident sin cos tan sec csc cot sinh cosh tanh sech csch coth arcsin
        arccos arctan arcsec arccsc arccot arcsinh arccosh arctanh arcsech
        arccsch arccoth exp ln log integers reals rationals naturalnumbers
        complexes primes exponentiale imaginaryi notanumber true false emptyset
        pi eulergamma infinity vector matrix matrixrow determinant transpose
        selector vectorproduct scalarproduct outerproduct mean sdev variance
        median mode moment a cbytes cerror cs declare factorof fn limit reln
        share tendsto mfraction
      ].freeze

      # MathML <code>MstackExpression</code>: MathExpression plus the
      # elementary-school stack layout elements; <code>mscarry</code> is
      # admitted for the gem's mscarry spec (spec/mml/v4/mscarry_spec.rb).
      STACK_EXPRESSION = %w[
        mmultiscripts maligngroup malignmark munderover semantics mscarries
        mscarry mphantom menclose mlongdiv mpadded msubsup mfenced msgroup mstack
        munder
        mtable mstyle mspace msline merror msrow mfrac mover mroot mtext msqrt
        mrow msub msup mi mo mn ms maction apply ci cn csymbol bind interval
        lambda inverse piecewise abs conjugate arg real imaginary floor ceiling
        quotient divide rem minus plus times power root max min gcd lcm sum
        product factorial and or xor not implies forall exists eq neq lt gt leq
        geq equivalent approx set list union intersect in notin notsubset
        notprsubset subset prsubset setdiff card cartesianproduct diff
        partialdiff int divergence grad curl laplacian compose domain codomain
        image ident sin cos tan sec csc cot sinh cosh tanh sech csch coth arcsin
        arccos arctan arcsec arccsc arccot arcsinh arccosh arctanh arcsech
        arccsch arccoth exp ln log integers reals rationals naturalnumbers
        complexes primes exponentiale imaginaryi notanumber true false emptyset
        pi eulergamma infinity vector matrix matrixrow determinant transpose
        selector vectorproduct scalarproduct outerproduct mean sdev variance
        median mode moment a cbytes cerror cs declare factorof fn limit reln
        share tendsto mfraction
      ].freeze

      SEMANTICS_CONTENT = %w[
        mmultiscripts maligngroup malignmark munderover semantics mphantom
        menclose mlongdiv mpadded msubsup mfenced mstack munder mtable mstyle
        mspace merror mfrac mover mroot mtext msqrt mrow msub msup mi mo mn ms
        maction apply ci cn csymbol annotation-xml bind interval lambda inverse
        piecewise abs conjugate arg real imaginary floor ceiling quotient divide
        rem minus plus times power root max min gcd lcm sum product factorial
        and or xor not implies forall exists eq neq lt gt leq geq equivalent
        approx set list union intersect in notin notsubset notprsubset subset
        prsubset setdiff card cartesianproduct diff partialdiff int divergence
        grad curl laplacian compose domain codomain image ident sin cos tan sec
        csc cot sinh cosh tanh sech csch coth arcsin arccos arctan arcsec arccsc
        arccot arcsinh arccosh arctanh arcsech arccsch arccoth exp ln log
        integers reals rationals naturalnumbers complexes primes exponentiale
        imaginaryi notanumber true false emptyset pi eulergamma infinity vector
        matrix matrixrow determinant transpose selector vectorproduct
        scalarproduct outerproduct mean sdev variance median mode moment a
        annotation cbytes cerror cs declare factorof fn limit reln share tendsto
        mfraction
      ].freeze

      CONTENT_EXPRESSION = %w[
        apply ci cn csymbol bind interval lambda inverse piecewise abs conjugate
        arg real imaginary floor ceiling quotient divide rem minus plus times
        power root max min gcd lcm sum product factorial and or xor not implies
        forall exists eq neq lt gt leq geq equivalent approx set list union
        intersect in notin notsubset notprsubset subset prsubset setdiff card
        cartesianproduct diff partialdiff int divergence grad curl laplacian
        compose domain codomain image ident sin cos tan sec csc cot sinh cosh
        tanh sech csch coth arcsin arccos arctan arcsec arccsc arccot arcsinh
        arccosh arctanh arcsech arccsch arccoth exp ln log integers reals
        rationals naturalnumbers complexes primes exponentiale imaginaryi
        notanumber true false emptyset pi eulergamma infinity vector matrix
        matrixrow determinant transpose selector vectorproduct scalarproduct
        outerproduct mean sdev variance median mode moment cbytes cerror cs
        declare factorof fn limit reln share tendsto mfraction
      ].freeze

      APPLY_CONTENT = %w[
        apply ci cn csymbol bind bvar condition interval lambda inverse degree
        piecewise abs conjugate arg real imaginary floor ceiling quotient divide
        rem minus plus times power root max min gcd lcm sum product factorial
        and or xor not implies forall exists eq neq lt gt leq geq equivalent
        approx set list union intersect in notin notsubset notprsubset subset
        prsubset setdiff card cartesianproduct diff partialdiff int lowlimit
        uplimit divergence grad curl laplacian compose domain codomain image
        ident sin cos tan sec csc cot sinh cosh tanh sech csch coth arcsin
        arccos arctan arcsec arccsc arccot arcsinh arccosh arctanh arcsech
        arccsch arccoth exp ln log integers reals rationals naturalnumbers
        complexes primes exponentiale imaginaryi notanumber true false emptyset
        pi eulergamma infinity vector matrix matrixrow determinant transpose
        selector vectorproduct scalarproduct outerproduct mean sdev variance
        median mode moment momentabout cbytes cerror cs declare
        domainofapplication factorof fn limit logbase reln share tendsto
        mfraction
      ].freeze

      LAMBDA_CONTENT = %w[
        apply ci cn csymbol bind bvar condition interval lambda inverse
        piecewise abs conjugate arg real imaginary floor ceiling quotient divide
        rem minus plus times power root max min gcd lcm sum product factorial
        and or xor not implies forall exists eq neq lt gt leq geq equivalent
        approx set list union intersect in notin notsubset notprsubset subset
        prsubset setdiff card cartesianproduct diff partialdiff int lowlimit
        uplimit divergence grad curl laplacian compose domain codomain image
        ident sin cos tan sec csc cot sinh cosh tanh sech csch coth arcsin
        arccos arctan arcsec arccsc arccot arcsinh arccosh arctanh arcsech
        arccsch arccoth exp ln log integers reals rationals naturalnumbers
        complexes primes exponentiale imaginaryi notanumber true false emptyset
        pi eulergamma infinity vector matrix matrixrow determinant transpose
        selector vectorproduct scalarproduct outerproduct mean sdev variance
        median mode moment cbytes cerror cs declare domainofapplication factorof
        fn limit reln share tendsto mfraction
      ].freeze

      BVAR_CONTENT = %w[
        semantics ci degree mfraction
      ].freeze

      PIECEWISE_CONTENT = %w[
        piece otherwise mfraction
      ].freeze

      NO_CHILDREN = [].freeze

      # Declares +tags+ as child-element collection attributes on +klass+,
      # filtered to the class's version universe and mapped in universe order.
      # Shared attributes (`id`, `xref`, `class`, ...) come with every
      # MathML element and are included here.
      def self.declare(klass, tags)
        register = klass.lutaml_default_register
        universe = UNIVERSES.fetch(register)
        children = universe & tags
        klass.include(Base::CommonAttributes)
        children.each do |tag|
          klass.attribute(attr_name(tag), tag.to_sym, collection: true)
        end
        return if children.empty?

        klass.xml do
          children.each do |tag|
            map_element tag, to: ContentModels.attr_name(tag)
          end
        end
      end

      # The attribute name a child element maps to (`mrow` -> `mrow_value`).
      def self.attr_name(tag)
        :"#{tag.tr('-', '_')}_value"
      end

      # MathML <code>MathExpression</code>: presentation, content and
      # semantics children (the presentation containers and <code>mtd</code>).
      module MathExpression
        def self.included(klass)
          ContentModels.declare(klass, MATH_EXPRESSION)
        end
      end

      # The `math` root content model (see MATH_ROOT).
      module MathRoot
        def self.included(klass)
          ContentModels.declare(klass, MATH_ROOT)
        end
      end

      # <code>MathExpression</code> plus the <code>none</code>
      # placeholder (Mmultiscripts, Mscarry, Msrow).
      module MathExpressionNone
        def self.included(klass)
          ContentModels.declare(klass, MATH_EXPRESSION_NONE)
        end
      end

      # <code>MathExpression</code> plus <code>none</code> and
      # <code>mscarry</code> (Mscarries).
      module MathExpressionNoneCarry
        def self.included(klass)
          ContentModels.declare(klass, MATH_EXPRESSION_NONE_CARRY)
        end
      end

      # <code>MstackExpression</code>: the stack layout family
      # (Mstack, Msgroup, Mlongdiv).
      module StackExpression
        def self.included(klass)
          ContentModels.declare(klass, STACK_EXPRESSION)
        end
      end

      # <code>semantics</code>: MathExpression followed by annotation elements.
      module SemanticsContent
        def self.included(klass)
          ContentModels.declare(klass, SEMANTICS_CONTENT)
        end
      end

      # MathML <code>ContExp</code>: the content expression vocabulary.
      module ContentExpression
        def self.included(klass)
          ContentModels.declare(klass, CONTENT_EXPRESSION)
        end
      end

      # <code>apply</code>/<code>bind</code> content: ContExp plus bound
      # variables and qualifiers.
      module ApplyContent
        def self.included(klass)
          ContentModels.declare(klass, APPLY_CONTENT)
        end
      end

      # <code>lambda</code>, <code>set</code>, <code>vector</code>,
      # <code>matrix</code>, <code>matrixrow</code> and <code>list</code>
      # content.
      module LambdaContent
        def self.included(klass)
          ContentModels.declare(klass, LAMBDA_CONTENT)
        end
      end

      # <code>bvar</code>: a bound variable (<code>ci</code> or
      # <code>semantics</code>) and its optional <code>degree</code>.
      module BvarContent
        def self.included(klass)
          ContentModels.declare(klass, BVAR_CONTENT)
        end
      end

      # <code>piecewise</code>: <code>piece</code> and <code>otherwise</code>.
      module PiecewiseContent
        def self.included(klass)
          ContentModels.declare(klass, PIECEWISE_CONTENT)
        end
      end

      # Elements whose content model has no child elements.
      module NoChildren
        def self.included(klass)
          ContentModels.declare(klass, NO_CHILDREN)
        end
      end

      # rubocop:enable Metrics/ModuleLength
    end
  end
end
