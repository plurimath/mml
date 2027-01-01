# frozen_string_literal: true

require "lutaml/model"

module Mml
  module V3
    extend Mml::VersionedParser

    # Foundational
    autoload :Configuration,   "mml/v3/configuration"
    autoload :Namespace,       "mml/v3/namespace"
    autoload :CommonElements,  "mml/v3/common_elements"

    # Presentation elements (one class per file)
    autoload :Maction,       "mml/v3/maction"
    autoload :Maligngroup,   "mml/v3/maligngroup"
    autoload :Malignmark,    "mml/v3/malignmark"
    autoload :Menclose,      "mml/v3/menclose"
    autoload :Merror,        "mml/v3/merror"
    autoload :Mfenced,       "mml/v3/mfenced"
    autoload :Mfrac,         "mml/v3/mfrac"
    autoload :Mfraction,     "mml/v3/mfraction"
    autoload :Mglyph,        "mml/v3/mglyph"
    autoload :Mi,            "mml/v3/mi"
    autoload :Mlabeledtr,    "mml/v3/mlabeledtr"
    autoload :Mlongdiv,      "mml/v3/mlongdiv"
    autoload :Mmultiscripts, "mml/v3/mmultiscripts"
    autoload :Mn,            "mml/v3/mn"
    autoload :Mo,            "mml/v3/mo"
    autoload :Mover,         "mml/v3/mover"
    autoload :Mpadded,       "mml/v3/mpadded"
    autoload :Mphantom,      "mml/v3/mphantom"
    autoload :Mprescripts,   "mml/v3/mprescripts"
    autoload :Mroot,         "mml/v3/mroot"
    autoload :Mrow,          "mml/v3/mrow"
    autoload :Ms,            "mml/v3/ms"
    autoload :Mscarries,     "mml/v3/mscarries"
    autoload :Mscarry,       "mml/v3/mscarry"
    autoload :Msgroup,       "mml/v3/msgroup"
    autoload :Msline,        "mml/v3/msline"
    autoload :Mspace,        "mml/v3/mspace"
    autoload :Msqrt,         "mml/v3/msqrt"
    autoload :Msrow,         "mml/v3/msrow"
    autoload :Mstack,        "mml/v3/mstack"
    autoload :Mstyle,        "mml/v3/mstyle"
    autoload :Msub,          "mml/v3/msub"
    autoload :Msubsup,       "mml/v3/msubsup"
    autoload :Msup,          "mml/v3/msup"
    autoload :Mtable,        "mml/v3/mtable"
    autoload :Mtd,           "mml/v3/mtd"
    autoload :Mtext,         "mml/v3/mtext"
    autoload :Mtr,           "mml/v3/mtr"
    autoload :Munder,        "mml/v3/munder"
    autoload :Munderover,    "mml/v3/munderover"
    autoload :None,          "mml/v3/none"
    autoload :Semantics,     "mml/v3/semantics"
    autoload :Math,          "mml/v3/math"

    # Content elements - one class per file
    autoload :AnnotationXml, "mml/v3/annotation_xml"
    autoload :Annotation,    "mml/v3/annotation"
    autoload :Apply,         "mml/v3/apply"
    autoload :Bind,          "mml/v3/bind"
    autoload :Ci,            "mml/v3/ci"
    autoload :Cn,            "mml/v3/cn"
    autoload :Csymbol,       "mml/v3/csymbol"
    autoload :Cbytes,        "mml/v3/cbytes"
    autoload :Cerror,        "mml/v3/cerror"
    autoload :Cs,            "mml/v3/cs"

    # Content elements - batch files (multiple classes per file).
    # Each autoload points to the shared file; the file is loaded once.
    # arith.rb
    autoload :Abs,         "mml/v3/arith"
    autoload :Conjugate,   "mml/v3/arith"
    autoload :Arg,         "mml/v3/arith"
    autoload :Real,        "mml/v3/arith"
    autoload :Imaginary,   "mml/v3/arith"
    autoload :Floor,       "mml/v3/arith"
    autoload :Ceiling,     "mml/v3/arith"
    autoload :Quotient,    "mml/v3/arith"
    autoload :Divide,      "mml/v3/arith"
    autoload :Rem,         "mml/v3/arith"
    autoload :Minus,       "mml/v3/arith"
    autoload :Plus,        "mml/v3/arith"
    autoload :Times,       "mml/v3/arith"
    autoload :Power,       "mml/v3/arith"
    autoload :Root,        "mml/v3/arith"
    autoload :Max,         "mml/v3/arith"
    autoload :Min,         "mml/v3/arith"
    autoload :Gcd,         "mml/v3/arith"
    autoload :Lcm,         "mml/v3/arith"
    autoload :Sum,         "mml/v3/arith"
    autoload :Product,     "mml/v3/arith"
    autoload :Factorial,   "mml/v3/arith"

    # calculus.rb
    autoload :Int,         "mml/v3/calculus"
    autoload :Diff,        "mml/v3/calculus"
    autoload :Partialdiff, "mml/v3/calculus"
    autoload :Limit,       "mml/v3/calculus"
    autoload :Lowlimit,    "mml/v3/calculus"
    autoload :Uplimit,     "mml/v3/calculus"
    autoload :Tendsto,     "mml/v3/calculus"

    # constants.rb
    autoload :Naturalnumbers, "mml/v3/constants"
    autoload :Primes,         "mml/v3/constants"
    autoload :Integers,       "mml/v3/constants"
    autoload :Rationals,      "mml/v3/constants"
    autoload :Reals,          "mml/v3/constants"
    autoload :Complexes,      "mml/v3/constants"
    autoload :Emptyset,       "mml/v3/constants"
    autoload :Exponentiale,   "mml/v3/constants"
    autoload :Imaginaryi,     "mml/v3/constants"
    autoload :Pi,             "mml/v3/constants"
    autoload :Eulergamma,     "mml/v3/constants"
    autoload :Mtrue,          "mml/v3/constants"
    autoload :Mfalse,         "mml/v3/constants"
    autoload :Infinity,       "mml/v3/constants"
    autoload :Notanumber,     "mml/v3/constants"

    # elementary_functions.rb
    autoload :Exp,      "mml/v3/elementary_functions"
    autoload :Ln,       "mml/v3/elementary_functions"
    autoload :Log,      "mml/v3/elementary_functions"
    autoload :Logbase,  "mml/v3/elementary_functions"
    autoload :Sin,      "mml/v3/elementary_functions"
    autoload :Cos,      "mml/v3/elementary_functions"
    autoload :Tan,      "mml/v3/elementary_functions"
    autoload :Sec,      "mml/v3/elementary_functions"
    autoload :Csc,      "mml/v3/elementary_functions"
    autoload :Cot,      "mml/v3/elementary_functions"
    autoload :Arcsin,   "mml/v3/elementary_functions"
    autoload :Arccos,   "mml/v3/elementary_functions"
    autoload :Arctan,   "mml/v3/elementary_functions"
    autoload :Arccot,   "mml/v3/elementary_functions"
    autoload :Arccsc,   "mml/v3/elementary_functions"
    autoload :Arcsec,   "mml/v3/elementary_functions"
    autoload :Sinh,     "mml/v3/elementary_functions"
    autoload :Cosh,     "mml/v3/elementary_functions"
    autoload :Tanh,     "mml/v3/elementary_functions"
    autoload :Sech,     "mml/v3/elementary_functions"
    autoload :Csch,     "mml/v3/elementary_functions"
    autoload :Coth,     "mml/v3/elementary_functions"
    autoload :Arcsinh,  "mml/v3/elementary_functions"
    autoload :Arccosh,  "mml/v3/elementary_functions"
    autoload :Arctanh,  "mml/v3/elementary_functions"
    autoload :Arccoth,  "mml/v3/elementary_functions"
    autoload :Arccsch,  "mml/v3/elementary_functions"
    autoload :Arcsech,  "mml/v3/elementary_functions"

    # functions.rb
    autoload :Compose,             "mml/v3/functions"
    autoload :Domain,              "mml/v3/functions"
    autoload :Codomain,            "mml/v3/functions"
    autoload :Image,               "mml/v3/functions"
    autoload :Ident,               "mml/v3/functions"
    autoload :Domainofapplication, "mml/v3/functions"

    # linear_algebra.rb
    autoload :Vector,         "mml/v3/linear_algebra"
    autoload :Matrix,         "mml/v3/linear_algebra"
    autoload :Matrixrow,      "mml/v3/linear_algebra"
    autoload :Determinant,    "mml/v3/linear_algebra"
    autoload :Transpose,      "mml/v3/linear_algebra"
    autoload :Selector,       "mml/v3/linear_algebra"
    autoload :Vectorproduct,  "mml/v3/linear_algebra"
    autoload :Scalarproduct,  "mml/v3/linear_algebra"
    autoload :Outerproduct,   "mml/v3/linear_algebra"

    # logic.rb
    autoload :And,      "mml/v3/logic"
    autoload :Or,       "mml/v3/logic"
    autoload :Xor,      "mml/v3/logic"
    autoload :Not,      "mml/v3/logic"
    autoload :Exists,   "mml/v3/logic"
    autoload :Forall,   "mml/v3/logic"
    autoload :Implies,  "mml/v3/logic"

    # relations.rb
    autoload :Eq,          "mml/v3/relations"
    autoload :Neq,         "mml/v3/relations"
    autoload :Leq,         "mml/v3/relations"
    autoload :Lt,          "mml/v3/relations"
    autoload :Geq,         "mml/v3/relations"
    autoload :Gt,          "mml/v3/relations"
    autoload :Equivalent,  "mml/v3/relations"
    autoload :Approx,      "mml/v3/relations"
    autoload :Factorof,    "mml/v3/relations"

    # sets.rb
    autoload :Set,              "mml/v3/sets"
    autoload :Mlist,            "mml/v3/sets"
    autoload :Union,            "mml/v3/sets"
    autoload :Intersect,        "mml/v3/sets"
    autoload :In,               "mml/v3/sets"
    autoload :Notin,            "mml/v3/sets"
    autoload :Subset,           "mml/v3/sets"
    autoload :Prsubset,         "mml/v3/sets"
    autoload :Notsubset,        "mml/v3/sets"
    autoload :Notprsubset,      "mml/v3/sets"
    autoload :Setdiff,          "mml/v3/sets"
    autoload :Card,             "mml/v3/sets"
    autoload :Cartesianproduct, "mml/v3/sets"

    # statistics.rb
    autoload :Mean,        "mml/v3/statistics"
    autoload :Sdev,        "mml/v3/statistics"
    autoload :Variance,    "mml/v3/statistics"
    autoload :Median,      "mml/v3/statistics"
    autoload :Mode,        "mml/v3/statistics"
    autoload :Moment,      "mml/v3/statistics"
    autoload :Momentabout, "mml/v3/statistics"

    # vector_calculus.rb
    autoload :Divergence, "mml/v3/vector_calculus"
    autoload :Grad,       "mml/v3/vector_calculus"
    autoload :Curl,       "mml/v3/vector_calculus"
    autoload :Laplacian,  "mml/v3/vector_calculus"

    # constructs.rb (all classes in one file)
    autoload :Bvar,       "mml/v3/constructs"
    autoload :Condition,  "mml/v3/constructs"
    autoload :Interval,   "mml/v3/constructs"
    autoload :Lambda,     "mml/v3/constructs"
    autoload :Inverse,    "mml/v3/constructs"
    autoload :Degree,     "mml/v3/constructs"
    autoload :Piecewise,  "mml/v3/constructs"
    autoload :Piece,      "mml/v3/constructs"
    autoload :Otherwise,  "mml/v3/constructs"
    autoload :Sep,        "mml/v3/constructs"

    # deprecated_content.rb (MathML 2 compatibility classes)
    autoload :Fn,         "mml/v3/deprecated_content"
    autoload :Reln,       "mml/v3/deprecated_content"
    autoload :Declare,    "mml/v3/deprecated_content"
    autoload :Share,      "mml/v3/deprecated_content"

    # Every model class this version registers with its Configuration, as
    # [id, constant name] pairs in registration order. Single source of
    # truth for the registration list.
    MODEL_REGISTRATIONS = Context.share([
                                          # Presentation element registrations
                                          %i[maction Maction],
                                          %i[maligngroup Maligngroup],
                                          %i[malignmark Malignmark],
                                          %i[menclose Menclose],
                                          %i[merror Merror],
                                          %i[mfenced Mfenced],
                                          %i[mfrac Mfrac],
                                          %i[mfraction Mfraction],
                                          %i[mglyph Mglyph],
                                          %i[mi Mi],
                                          %i[mlabeledtr Mlabeledtr],
                                          %i[mlongdiv Mlongdiv],
                                          %i[mmultiscripts Mmultiscripts],
                                          %i[mn Mn],
                                          %i[mo Mo],
                                          %i[mover Mover],
                                          %i[mpadded Mpadded],
                                          %i[mphantom Mphantom],
                                          %i[mprescripts Mprescripts],
                                          %i[mroot Mroot],
                                          %i[mrow Mrow],
                                          %i[ms Ms],
                                          %i[mscarries Mscarries],
                                          %i[mscarry Mscarry],
                                          %i[msgroup Msgroup],
                                          %i[msline Msline],
                                          %i[mspace Mspace],
                                          %i[msqrt Msqrt],
                                          %i[msrow Msrow],
                                          %i[mstack Mstack],
                                          %i[mstyle Mstyle],
                                          %i[msub Msub],
                                          %i[msubsup Msubsup],
                                          %i[msup Msup],
                                          %i[mtable Mtable],
                                          %i[mtd Mtd],
                                          %i[mtext Mtext],
                                          %i[mtr Mtr],
                                          %i[munder Munder],
                                          %i[munderover Munderover],
                                          %i[none None],
                                          %i[semantics Semantics],
                                          %i[math Math],
                                          # Content element registrations
                                          %i[annotation Annotation],
                                          %i[annotation-xml AnnotationXml],
                                          %i[apply Apply],
                                          %i[bvar Bvar],
                                          %i[bind Bind],
                                          %i[ci Ci],
                                          %i[cn Cn],
                                          %i[condition Condition],
                                          %i[csymbol Csymbol],
                                          %i[degree Degree],
                                          %i[fn Fn],
                                          %i[interval Interval],
                                          %i[inverse Inverse],
                                          %i[lambda Lambda],
                                          %i[otherwise Otherwise],
                                          %i[piece Piece],
                                          %i[piecewise Piecewise],
                                          %i[reln Reln],
                                          %i[sep Sep],
                                          %i[declare Declare],
                                          %i[share Share],
                                          %i[cbytes Cbytes],
                                          %i[cerror Cerror],
                                          %i[cs Cs],
                                          # Arith
                                          %i[abs Abs],
                                          %i[conjugate Conjugate],
                                          %i[arg Arg],
                                          %i[real Real],
                                          %i[imaginary Imaginary],
                                          %i[floor Floor],
                                          %i[ceiling Ceiling],
                                          %i[quotient Quotient],
                                          %i[divide Divide],
                                          %i[rem Rem],
                                          %i[minus Minus],
                                          %i[plus Plus],
                                          %i[times Times],
                                          %i[power Power],
                                          %i[root Root],
                                          %i[max Max],
                                          %i[min Min],
                                          %i[gcd Gcd],
                                          %i[lcm Lcm],
                                          %i[sum Sum],
                                          %i[product Product],
                                          %i[factorial Factorial],
                                          # Calculus
                                          %i[int Int],
                                          %i[diff Diff],
                                          %i[partialdiff Partialdiff],
                                          %i[limit Limit],
                                          %i[lowlimit Lowlimit],
                                          %i[uplimit Uplimit],
                                          %i[tendsto Tendsto],
                                          # Elementary functions
                                          %i[exp Exp],
                                          %i[ln Ln],
                                          %i[log Log],
                                          %i[logbase Logbase],
                                          %i[sin Sin],
                                          %i[cos Cos],
                                          %i[tan Tan],
                                          %i[sec Sec],
                                          %i[csc Csc],
                                          %i[cot Cot],
                                          %i[arcsin Arcsin],
                                          %i[arccos Arccos],
                                          %i[arctan Arctan],
                                          %i[arccot Arccot],
                                          %i[arccsc Arccsc],
                                          %i[arcsec Arcsec],
                                          %i[sinh Sinh],
                                          %i[cosh Cosh],
                                          %i[tanh Tanh],
                                          %i[sech Sech],
                                          %i[csch Csch],
                                          %i[coth Coth],
                                          %i[arcsinh Arcsinh],
                                          %i[arccosh Arccosh],
                                          %i[arctanh Arctanh],
                                          %i[arccoth Arccoth],
                                          %i[arccsch Arccsch],
                                          %i[arcsech Arcsech],
                                          # Logic
                                          %i[and And],
                                          %i[or Or],
                                          %i[xor Xor],
                                          %i[not Not],
                                          %i[exists Exists],
                                          %i[forall Forall],
                                          %i[implies Implies],
                                          # Functions
                                          %i[compose Compose],
                                          %i[domain Domain],
                                          %i[codomain Codomain],
                                          %i[image Image],
                                          %i[ident Ident],
                                          %i[domainofapplication Domainofapplication],
                                          # Relations
                                          %i[eq Eq],
                                          %i[neq Neq],
                                          %i[leq Leq],
                                          %i[lt Lt],
                                          %i[geq Geq],
                                          %i[gt Gt],
                                          %i[equivalent Equivalent],
                                          %i[approx Approx],
                                          %i[factorof Factorof],
                                          # Sets
                                          %i[set Set],
                                          %i[list Mlist],
                                          %i[union Union],
                                          %i[intersect Intersect],
                                          %i[in In],
                                          %i[notin Notin],
                                          %i[subset Subset],
                                          %i[prsubset Prsubset],
                                          %i[notsubset Notsubset],
                                          %i[notprsubset Notprsubset],
                                          %i[setdiff Setdiff],
                                          %i[card Card],
                                          %i[cartesianproduct Cartesianproduct],
                                          # Vector calculus
                                          %i[divergence Divergence],
                                          %i[grad Grad],
                                          %i[curl Curl],
                                          %i[laplacian Laplacian],
                                          # Constants
                                          %i[naturalnumbers Naturalnumbers],
                                          %i[primes Primes],
                                          %i[integers Integers],
                                          %i[rationals Rationals],
                                          %i[reals Reals],
                                          %i[complexes Complexes],
                                          %i[emptyset Emptyset],
                                          %i[exponentiale Exponentiale],
                                          %i[imaginaryi Imaginaryi],
                                          %i[pi Pi],
                                          %i[eulergamma Eulergamma],
                                          %i[true Mtrue],
                                          %i[false Mfalse],
                                          %i[infinity Infinity],
                                          %i[notanumber Notanumber],
                                          # Linear algebra
                                          %i[vector Vector],
                                          %i[matrix Matrix],
                                          %i[matrixrow Matrixrow],
                                          %i[determinant Determinant],
                                          %i[transpose Transpose],
                                          %i[selector Selector],
                                          %i[vectorproduct Vectorproduct],
                                          %i[scalarproduct Scalarproduct],
                                          %i[outerproduct Outerproduct],
                                          # Statistics
                                          %i[mean Mean],
                                          %i[sdev Sdev],
                                          %i[variance Variance],
                                          %i[median Median],
                                          %i[mode Mode],
                                          %i[moment Moment],
                                          %i[momentabout Momentabout],
                                        ])

    # Registers every element id with this version's Configuration as a
    # lazy element type: the element class itself loads on first use.
    # Call it through register_models!, which runs it once per process.
    def self.register_all_models
      Configuration.register_lazy_models(
        MODEL_REGISTRATIONS.to_h do |id, constant_name|
          [id, LazyElements.build(self, id, constant_name)]
        end,
      )
      # Ruby < 3.4 cannot autoload from a worker Ractor: keep the
      # pre-lazy eager registration there.
      LazyElements.preload!(self) unless LazyElements.worker_autoload?
    end

    register_models!
  end
end
