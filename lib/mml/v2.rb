# frozen_string_literal: true

require "lutaml/model"

module Mml
  module V2
    extend Mml::VersionedParser

    # Foundational
    autoload :Configuration,   "mml/v2/configuration"
    autoload :Namespace,       "mml/v2/namespace"
    autoload :CommonElements,  "mml/v2/common_elements"

    # Presentation elements (one class per file)
    autoload :Maction,       "mml/v2/maction"
    autoload :Maligngroup,   "mml/v2/maligngroup"
    autoload :Malignmark,    "mml/v2/malignmark"
    autoload :Menclose,      "mml/v2/menclose"
    autoload :Merror,        "mml/v2/merror"
    autoload :Mfenced,       "mml/v2/mfenced"
    autoload :Mfrac,         "mml/v2/mfrac"
    autoload :Mfraction,     "mml/v2/mfraction"
    autoload :Mglyph,        "mml/v2/mglyph"
    autoload :Mi,            "mml/v2/mi"
    autoload :Mlabeledtr,    "mml/v2/mlabeledtr"
    autoload :Mlongdiv,      "mml/v2/mlongdiv"
    autoload :Mmultiscripts, "mml/v2/mmultiscripts"
    autoload :Mn,            "mml/v2/mn"
    autoload :Mo,            "mml/v2/mo"
    autoload :Mover,         "mml/v2/mover"
    autoload :Mpadded,       "mml/v2/mpadded"
    autoload :Mphantom,      "mml/v2/mphantom"
    autoload :Mprescripts,   "mml/v2/mprescripts"
    autoload :Mroot,         "mml/v2/mroot"
    autoload :Mrow,          "mml/v2/mrow"
    autoload :Ms,            "mml/v2/ms"
    autoload :Mscarries,     "mml/v2/mscarries"
    autoload :Mscarry,       "mml/v2/mscarry"
    autoload :Msgroup,       "mml/v2/msgroup"
    autoload :Msline,        "mml/v2/msline"
    autoload :Mspace,        "mml/v2/mspace"
    autoload :Msqrt,         "mml/v2/msqrt"
    autoload :Msrow,         "mml/v2/msrow"
    autoload :Mstack,        "mml/v2/mstack"
    autoload :Mstyle,        "mml/v2/mstyle"
    autoload :Msub,          "mml/v2/msub"
    autoload :Msubsup,       "mml/v2/msubsup"
    autoload :Msup,          "mml/v2/msup"
    autoload :Mtable,        "mml/v2/mtable"
    autoload :Mtd,           "mml/v2/mtd"
    autoload :Mtext,         "mml/v2/mtext"
    autoload :Mtr,           "mml/v2/mtr"
    autoload :Munder,        "mml/v2/munder"
    autoload :Munderover,    "mml/v2/munderover"
    autoload :None,          "mml/v2/none"
    autoload :Semantics,     "mml/v2/semantics"
    autoload :Math,          "mml/v2/math"

    # Content elements - one class per file
    autoload :Annotation,    "mml/v2/annotation"
    autoload :AnnotationXml, "mml/v2/annotation_xml"
    autoload :Apply,         "mml/v2/apply"
    autoload :Bvar,          "mml/v2/bvar"
    autoload :Bind,          "mml/v2/bind"
    autoload :Ci,            "mml/v2/ci"
    autoload :Cn,            "mml/v2/cn"
    autoload :Condition,     "mml/v2/condition"
    autoload :Csymbol,       "mml/v2/csymbol"
    autoload :Degree,        "mml/v2/degree"
    autoload :Fn,            "mml/v2/fn"
    autoload :Interval,      "mml/v2/interval"
    autoload :Inverse,       "mml/v2/inverse"
    autoload :Lambda,        "mml/v2/lambda"
    autoload :Otherwise,     "mml/v2/otherwise"
    autoload :Piece,         "mml/v2/piece"
    autoload :Piecewise,     "mml/v2/piecewise"
    autoload :Reln,          "mml/v2/reln"
    autoload :Sep,           "mml/v2/sep"

    # Content elements - batch files (multiple classes per file).
    # arith.rb
    autoload :Abs,         "mml/v2/arith"
    autoload :Conjugate,   "mml/v2/arith"
    autoload :Arg,         "mml/v2/arith"
    autoload :Real,        "mml/v2/arith"
    autoload :Imaginary,   "mml/v2/arith"
    autoload :Floor,       "mml/v2/arith"
    autoload :Ceiling,     "mml/v2/arith"
    autoload :Quotient,    "mml/v2/arith"
    autoload :Divide,      "mml/v2/arith"
    autoload :Rem,         "mml/v2/arith"
    autoload :Minus,       "mml/v2/arith"
    autoload :Plus,        "mml/v2/arith"
    autoload :Times,       "mml/v2/arith"
    autoload :Power,       "mml/v2/arith"
    autoload :Root,        "mml/v2/arith"
    autoload :Max,         "mml/v2/arith"
    autoload :Min,         "mml/v2/arith"
    autoload :Gcd,         "mml/v2/arith"
    autoload :Lcm,         "mml/v2/arith"
    autoload :Sum,         "mml/v2/arith"
    autoload :Product,     "mml/v2/arith"
    autoload :Factorial,   "mml/v2/arith"

    # calculus.rb
    autoload :Int,         "mml/v2/calculus"
    autoload :Diff,        "mml/v2/calculus"
    autoload :Partialdiff, "mml/v2/calculus"
    autoload :Limit,       "mml/v2/calculus"
    autoload :Lowlimit,    "mml/v2/calculus"
    autoload :Uplimit,     "mml/v2/calculus"
    autoload :Tendsto,     "mml/v2/calculus"

    # constants.rb
    autoload :Naturalnumbers, "mml/v2/constants"
    autoload :Primes,         "mml/v2/constants"
    autoload :Integers,       "mml/v2/constants"
    autoload :Rationals,      "mml/v2/constants"
    autoload :Reals,          "mml/v2/constants"
    autoload :Complexes,      "mml/v2/constants"
    autoload :Emptyset,       "mml/v2/constants"
    autoload :Exponentiale,   "mml/v2/constants"
    autoload :Imaginaryi,     "mml/v2/constants"
    autoload :Pi,             "mml/v2/constants"
    autoload :Eulergamma,     "mml/v2/constants"
    autoload :Mtrue,          "mml/v2/constants"
    autoload :Mfalse,         "mml/v2/constants"
    autoload :Infinity,       "mml/v2/constants"
    autoload :Notanumber,     "mml/v2/constants"

    # elementary_functions.rb
    autoload :Exp,      "mml/v2/elementary_functions"
    autoload :Ln,       "mml/v2/elementary_functions"
    autoload :Log,      "mml/v2/elementary_functions"
    autoload :Logbase,  "mml/v2/elementary_functions"
    autoload :Sin,      "mml/v2/elementary_functions"
    autoload :Cos,      "mml/v2/elementary_functions"
    autoload :Tan,      "mml/v2/elementary_functions"
    autoload :Sec,      "mml/v2/elementary_functions"
    autoload :Csc,      "mml/v2/elementary_functions"
    autoload :Cot,      "mml/v2/elementary_functions"
    autoload :Arcsin,   "mml/v2/elementary_functions"
    autoload :Arccos,   "mml/v2/elementary_functions"
    autoload :Arctan,   "mml/v2/elementary_functions"
    autoload :Arccot,   "mml/v2/elementary_functions"
    autoload :Arccsc,   "mml/v2/elementary_functions"
    autoload :Arcsec,   "mml/v2/elementary_functions"
    autoload :Sinh,     "mml/v2/elementary_functions"
    autoload :Cosh,     "mml/v2/elementary_functions"
    autoload :Tanh,     "mml/v2/elementary_functions"
    autoload :Sech,     "mml/v2/elementary_functions"
    autoload :Csch,     "mml/v2/elementary_functions"
    autoload :Coth,     "mml/v2/elementary_functions"
    autoload :Arcsinh,  "mml/v2/elementary_functions"
    autoload :Arccosh,  "mml/v2/elementary_functions"
    autoload :Arctanh,  "mml/v2/elementary_functions"
    autoload :Arccoth,  "mml/v2/elementary_functions"
    autoload :Arccsch,  "mml/v2/elementary_functions"
    autoload :Arcsech,  "mml/v2/elementary_functions"

    # functions.rb
    autoload :Compose,             "mml/v2/functions"
    autoload :Domain,              "mml/v2/functions"
    autoload :Codomain,            "mml/v2/functions"
    autoload :Image,               "mml/v2/functions"
    autoload :Ident,               "mml/v2/functions"
    autoload :Domainofapplication, "mml/v2/functions"

    # linear_algebra.rb
    autoload :Vector,         "mml/v2/linear_algebra"
    autoload :Matrix,         "mml/v2/linear_algebra"
    autoload :Matrixrow,      "mml/v2/linear_algebra"
    autoload :Determinant,    "mml/v2/linear_algebra"
    autoload :Transpose,      "mml/v2/linear_algebra"
    autoload :Selector,       "mml/v2/linear_algebra"
    autoload :Vectorproduct,  "mml/v2/linear_algebra"
    autoload :Scalarproduct,  "mml/v2/linear_algebra"
    autoload :Outerproduct,   "mml/v2/linear_algebra"

    # logic.rb
    autoload :And,      "mml/v2/logic"
    autoload :Or,       "mml/v2/logic"
    autoload :Xor,      "mml/v2/logic"
    autoload :Not,      "mml/v2/logic"
    autoload :Exists,   "mml/v2/logic"
    autoload :Forall,   "mml/v2/logic"
    autoload :Implies,  "mml/v2/logic"

    # relations.rb
    autoload :Eq,          "mml/v2/relations"
    autoload :Neq,         "mml/v2/relations"
    autoload :Leq,         "mml/v2/relations"
    autoload :Lt,          "mml/v2/relations"
    autoload :Geq,         "mml/v2/relations"
    autoload :Gt,          "mml/v2/relations"
    autoload :Equivalent,  "mml/v2/relations"
    autoload :Approx,      "mml/v2/relations"
    autoload :Factorof,    "mml/v2/relations"

    # sets.rb
    autoload :Set,              "mml/v2/sets"
    autoload :Mlist,            "mml/v2/sets"
    autoload :Union,            "mml/v2/sets"
    autoload :Intersect,        "mml/v2/sets"
    autoload :In,               "mml/v2/sets"
    autoload :Notin,            "mml/v2/sets"
    autoload :Subset,           "mml/v2/sets"
    autoload :Prsubset,         "mml/v2/sets"
    autoload :Notsubset,        "mml/v2/sets"
    autoload :Notprsubset,      "mml/v2/sets"
    autoload :Setdiff,          "mml/v2/sets"
    autoload :Card,             "mml/v2/sets"
    autoload :Cartesianproduct, "mml/v2/sets"

    # statistics.rb
    autoload :Mean,        "mml/v2/statistics"
    autoload :Sdev,        "mml/v2/statistics"
    autoload :Variance,    "mml/v2/statistics"
    autoload :Median,      "mml/v2/statistics"
    autoload :Mode,        "mml/v2/statistics"
    autoload :Moment,      "mml/v2/statistics"
    autoload :Momentabout, "mml/v2/statistics"

    # vector_calculus.rb
    autoload :Divergence, "mml/v2/vector_calculus"
    autoload :Grad,       "mml/v2/vector_calculus"
    autoload :Curl,       "mml/v2/vector_calculus"
    autoload :Laplacian,  "mml/v2/vector_calculus"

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
