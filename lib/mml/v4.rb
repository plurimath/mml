# frozen_string_literal: true

require "lutaml/model"

module Mml
  module V4
    extend Mml::VersionedParser

    # Foundational
    autoload :Configuration,   "mml/v4/configuration"
    autoload :Namespace,       "mml/v4/namespace"
    autoload :CommonElements,  "mml/v4/common_elements"

    # Presentation elements
    autoload :A,             "mml/v4/a"
    autoload :Maction,       "mml/v4/maction"
    autoload :Maligngroup,   "mml/v4/maligngroup"
    autoload :Malignmark,    "mml/v4/malignmark"
    autoload :Menclose,      "mml/v4/menclose"
    autoload :Merror,       "mml/v4/merror"
    autoload :Mfenced,      "mml/v4/mfenced"
    autoload :Mfrac,        "mml/v4/mfrac"
    autoload :Mfraction,    "mml/v4/mfraction"
    autoload :Mglyph,       "mml/v4/mglyph"
    autoload :Mi, "mml/v4/mi"
    autoload :Mlongdiv, "mml/v4/mlongdiv"
    autoload :Mn,            "mml/v4/mn"
    autoload :Mo,            "mml/v4/mo"
    autoload :Mover,        "mml/v4/mover"
    autoload :Mpadded,      "mml/v4/mpadded"
    autoload :Mphantom,     "mml/v4/mphantom"
    autoload :Mprescripts,  "mml/v4/mprescripts"
    autoload :Mroot,        "mml/v4/mroot"
    autoload :Mrow,         "mml/v4/mrow"
    autoload :Ms, "mml/v4/ms"
    autoload :Mscarries,    "mml/v4/mscarries"
    autoload :Mscarry,      "mml/v4/mscarry"
    autoload :Msgroup,      "mml/v4/msgroup"
    autoload :Msline,       "mml/v4/msline"
    autoload :Mspace,       "mml/v4/mspace"
    autoload :Msqrt,        "mml/v4/msqrt"
    autoload :Msrow,        "mml/v4/msrow"
    autoload :Mstack,       "mml/v4/mstack"
    autoload :Mstyle,       "mml/v4/mstyle"
    autoload :Msub,         "mml/v4/msub"
    autoload :Msubsup,      "mml/v4/msubsup"
    autoload :Msup,         "mml/v4/msup"
    autoload :Mtd,          "mml/v4/mtd"
    autoload :Mtable,       "mml/v4/mtable"
    autoload :Mtext,        "mml/v4/mtext"
    autoload :Mtr,          "mml/v4/mtr"
    autoload :Mlabeledtr, "mml/v4/mlabeledtr"
    autoload :Munder,       "mml/v4/munder"
    autoload :Munderover,   "mml/v4/munderover"
    autoload :Mmultiscripts, "mml/v4/mmultiscripts"
    autoload :None,         "mml/v4/none"
    autoload :Semantics,    "mml/v4/semantics"
    autoload :Math,         "mml/v4/math"

    # Content elements - autoloaded individually
    autoload :AnnotationXml, "mml/v4/annotation_xml"
    autoload :Annotation, "mml/v4/annotation"
    autoload :Apply, "mml/v4/apply"
    autoload :Cbytes, "mml/v4/cbytes"
    autoload :Cerror, "mml/v4/cerror"
    autoload :Ci,           "mml/v4/ci"
    autoload :Cn,           "mml/v4/cn"
    autoload :Cs, "mml/v4/cs"
    autoload :Csymbol,      "mml/v4/csymbol"
    autoload :Bvar,         "mml/v4/constructs"
    autoload :Condition,    "mml/v4/constructs"
    autoload :Interval,     "mml/v4/constructs"
    autoload :Lambda,       "mml/v4/constructs"
    autoload :Inverse,      "mml/v4/constructs"
    autoload :Degree,       "mml/v4/constructs"
    autoload :Piecewise,    "mml/v4/constructs"
    autoload :Piece,        "mml/v4/constructs"
    autoload :Otherwise, "mml/v4/constructs"
    autoload :Sep,          "mml/v4/constructs"
    autoload :Bind,         "mml/v4/constructs"
    autoload :Fn,           "mml/v4/deprecated_content"
    autoload :Reln,         "mml/v4/deprecated_content"
    autoload :Declare,      "mml/v4/deprecated_content"
    autoload :Share,        "mml/v4/deprecated_content"
    autoload :Abs,          "mml/v4/arith"
    autoload :Conjugate, "mml/v4/arith"
    autoload :Arg,          "mml/v4/arith"
    autoload :Real,         "mml/v4/arith"
    autoload :Imaginary, "mml/v4/arith"
    autoload :Floor,        "mml/v4/arith"
    autoload :Ceiling,      "mml/v4/arith"
    autoload :Quotient,     "mml/v4/arith"
    autoload :Divide,       "mml/v4/arith"
    autoload :Rem,          "mml/v4/arith"
    autoload :Minus,        "mml/v4/arith"
    autoload :Plus,         "mml/v4/arith"
    autoload :Times,        "mml/v4/arith"
    autoload :Power,        "mml/v4/arith"
    autoload :Root,         "mml/v4/arith"
    autoload :Max,          "mml/v4/arith"
    autoload :Min,          "mml/v4/arith"
    autoload :Gcd,          "mml/v4/arith"
    autoload :Lcm,          "mml/v4/arith"
    autoload :Sum,          "mml/v4/arith"
    autoload :Product,      "mml/v4/arith"
    autoload :Factorial,    "mml/v4/arith"
    autoload :And,          "mml/v4/logic"
    autoload :Or,           "mml/v4/logic"
    autoload :Xor,          "mml/v4/logic"
    autoload :Not,          "mml/v4/logic"
    autoload :Implies,     "mml/v4/logic"
    autoload :Forall,      "mml/v4/logic"
    autoload :Exists,      "mml/v4/logic"
    autoload :Eq,           "mml/v4/relations"
    autoload :Neq,          "mml/v4/relations"
    autoload :Lt,           "mml/v4/relations"
    autoload :Gt,           "mml/v4/relations"
    autoload :Leq,          "mml/v4/relations"
    autoload :Geq,          "mml/v4/relations"
    autoload :Equivalent,   "mml/v4/relations"
    autoload :Approx,       "mml/v4/relations"
    autoload :Set,          "mml/v4/sets"
    autoload :List,         "mml/v4/sets"
    autoload :Union,        "mml/v4/sets"
    autoload :Intersect,    "mml/v4/sets"
    autoload :In,           "mml/v4/sets"
    autoload :Notin,        "mml/v4/sets"
    autoload :Notsubset,    "mml/v4/sets"
    autoload :Notprsubset,  "mml/v4/sets"
    autoload :Subset,       "mml/v4/sets"
    autoload :Prsubset,     "mml/v4/sets"
    autoload :Setdiff,      "mml/v4/sets"
    autoload :Card,         "mml/v4/sets"
    autoload :Cartesianproduct, "mml/v4/sets"
    autoload :Diff,         "mml/v4/calculus"
    autoload :Partialdiff,  "mml/v4/calculus"
    autoload :Factorof,     "mml/v4/factorof"
    autoload :Int,          "mml/v4/calculus"
    autoload :Limit,        "mml/v4/limit"
    autoload :Lowlimit,     "mml/v4/calculus"
    autoload :Tendsto,      "mml/v4/tendsto"
    autoload :Uplimit,      "mml/v4/calculus"
    autoload :Divergence,   "mml/v4/vector_calculus"
    autoload :Grad,         "mml/v4/vector_calculus"
    autoload :Curl,         "mml/v4/vector_calculus"
    autoload :Laplacian,    "mml/v4/vector_calculus"
    autoload :Compose,             "mml/v4/functions"
    autoload :Domain,              "mml/v4/functions"
    autoload :Codomain,            "mml/v4/functions"
    autoload :Image,               "mml/v4/functions"
    autoload :Ident,               "mml/v4/functions"
    autoload :Domainofapplication, "mml/v4/functions"
    autoload :Sin,          "mml/v4/elementary_functions"
    autoload :Cos,          "mml/v4/elementary_functions"
    autoload :Tan,          "mml/v4/elementary_functions"
    autoload :Sec,          "mml/v4/elementary_functions"
    autoload :Csc,          "mml/v4/elementary_functions"
    autoload :Cot,          "mml/v4/elementary_functions"
    autoload :Sinh,         "mml/v4/elementary_functions"
    autoload :Cosh,         "mml/v4/elementary_functions"
    autoload :Tanh,         "mml/v4/elementary_functions"
    autoload :Sech,         "mml/v4/elementary_functions"
    autoload :Csch,         "mml/v4/elementary_functions"
    autoload :Coth,         "mml/v4/elementary_functions"
    autoload :Arcsin,       "mml/v4/elementary_functions"
    autoload :Arccos,       "mml/v4/elementary_functions"
    autoload :Arctan,       "mml/v4/elementary_functions"
    autoload :Arcsec,       "mml/v4/elementary_functions"
    autoload :Arccsc,       "mml/v4/elementary_functions"
    autoload :Arccot,       "mml/v4/elementary_functions"
    autoload :Arcsinh,      "mml/v4/elementary_functions"
    autoload :Arccosh,      "mml/v4/elementary_functions"
    autoload :Arctanh,      "mml/v4/elementary_functions"
    autoload :Arcsech,      "mml/v4/elementary_functions"
    autoload :Arccsch,      "mml/v4/elementary_functions"
    autoload :Arccoth,      "mml/v4/elementary_functions"
    autoload :Exp,          "mml/v4/elementary_functions"
    autoload :Ln,           "mml/v4/elementary_functions"
    autoload :Log,          "mml/v4/elementary_functions"
    autoload :Logbase,      "mml/v4/elementary_functions"
    autoload :Integers,     "mml/v4/constants"
    autoload :Reals,        "mml/v4/constants"
    autoload :Rationals,    "mml/v4/constants"
    autoload :Naturalnumbers, "mml/v4/constants"
    autoload :Complexes,    "mml/v4/constants"
    autoload :Primes,       "mml/v4/constants"
    autoload :Exponentiale, "mml/v4/constants"
    autoload :Imaginaryi,   "mml/v4/constants"
    autoload :Notanumber,   "mml/v4/constants"
    autoload :True,         "mml/v4/constants"
    autoload :False,        "mml/v4/constants"
    autoload :Emptyset,     "mml/v4/constants"
    autoload :Pi,           "mml/v4/constants"
    autoload :Eulergamma,   "mml/v4/constants"
    autoload :Infinity,     "mml/v4/constants"
    autoload :Vector,       "mml/v4/linear_algebra"
    autoload :Matrix,       "mml/v4/linear_algebra"
    autoload :Matrixrow,    "mml/v4/linear_algebra"
    autoload :Determinant,  "mml/v4/linear_algebra"
    autoload :Transpose,    "mml/v4/linear_algebra"
    autoload :Selector,     "mml/v4/linear_algebra"
    autoload :Vectorproduct,  "mml/v4/linear_algebra"
    autoload :Scalarproduct,  "mml/v4/linear_algebra"
    autoload :Outerproduct,   "mml/v4/linear_algebra"
    autoload :Mean,         "mml/v4/statistics"
    autoload :Sdev,         "mml/v4/statistics"
    autoload :Variance,     "mml/v4/statistics"
    autoload :Median,       "mml/v4/statistics"
    autoload :Mode,         "mml/v4/statistics"
    autoload :Moment,       "mml/v4/statistics"
    autoload :Momentabout,  "mml/v4/statistics"

    # Every model class this version registers with its Configuration, as
    # [id, constant name] pairs in registration order. Single source of
    # truth for the registration list.
    MODEL_REGISTRATIONS = Context.share([
                                          # Presentation element registrations
                                          %i[a A],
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
                                          %i[mlongdiv Mlongdiv],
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
                                          %i[mtd Mtd],
                                          %i[mtable Mtable],
                                          %i[mtext Mtext],
                                          %i[mtr Mtr],
                                          %i[mlabeledtr Mlabeledtr],
                                          %i[munder Munder],
                                          %i[munderover Munderover],
                                          %i[mmultiscripts Mmultiscripts],
                                          %i[none None],
                                          %i[semantics Semantics],
                                          %i[math Math],
                                          # Content element registrations
                                          %i[annotation Annotation],
                                          %i[annotation-xml AnnotationXml],
                                          %i[apply Apply],
                                          %i[cbytes Cbytes],
                                          %i[cerror Cerror],
                                          %i[ci Ci],
                                          %i[cn Cn],
                                          %i[cs Cs],
                                          %i[csymbol Csymbol],
                                          # Constructs (bvar, condition, interval, lambda, inverse, degree, piecewise, piece, otherwise, sep, bind)
                                          %i[bvar Bvar],
                                          %i[condition Condition],
                                          %i[interval Interval],
                                          %i[lambda Lambda],
                                          %i[inverse Inverse],
                                          %i[degree Degree],
                                          %i[piecewise Piecewise],
                                          %i[piece Piece],
                                          %i[otherwise Otherwise],
                                          %i[sep Sep],
                                          %i[bind Bind],
                                          # V2 compatibility (fn, reln, declare, share)
                                          %i[fn Fn],
                                          %i[reln Reln],
                                          %i[declare Declare],
                                          %i[share Share],
                                          # Arith (22 classes)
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
                                          # Logic (7)
                                          %i[and And],
                                          %i[or Or],
                                          %i[xor Xor],
                                          %i[not Not],
                                          %i[implies Implies],
                                          %i[forall Forall],
                                          %i[exists Exists],
                                          # Relations (8 - no Factorof)
                                          %i[eq Eq],
                                          %i[neq Neq],
                                          %i[lt Lt],
                                          %i[gt Gt],
                                          %i[leq Leq],
                                          %i[geq Geq],
                                          %i[equivalent Equivalent],
                                          %i[approx Approx],
                                          %i[factorof Factorof],
                                          # Sets (13 - uses List not Mlist)
                                          %i[set Set],
                                          %i[list List],
                                          %i[union Union],
                                          %i[intersect Intersect],
                                          %i[in In],
                                          %i[notin Notin],
                                          %i[notsubset Notsubset],
                                          %i[notprsubset Notprsubset],
                                          %i[subset Subset],
                                          %i[prsubset Prsubset],
                                          %i[setdiff Setdiff],
                                          %i[card Card],
                                          %i[cartesianproduct Cartesianproduct],
                                          # Calculus (5 - no Limit, Tendsto)
                                          %i[diff Diff],
                                          %i[partialdiff Partialdiff],
                                          %i[int Int],
                                          %i[limit Limit],
                                          %i[lowlimit Lowlimit],
                                          %i[tendsto Tendsto],
                                          %i[uplimit Uplimit],
                                          # Vector Calculus (4)
                                          %i[divergence Divergence],
                                          %i[grad Grad],
                                          %i[curl Curl],
                                          %i[laplacian Laplacian],
                                          # Functions (5 + Domainofapplication)
                                          %i[compose Compose],
                                          %i[domain Domain],
                                          %i[codomain Codomain],
                                          %i[image Image],
                                          %i[ident Ident],
                                          %i[domainofapplication Domainofapplication],
                                          # Elementary Functions (27 + Logbase)
                                          %i[sin Sin],
                                          %i[cos Cos],
                                          %i[tan Tan],
                                          %i[sec Sec],
                                          %i[csc Csc],
                                          %i[cot Cot],
                                          %i[sinh Sinh],
                                          %i[cosh Cosh],
                                          %i[tanh Tanh],
                                          %i[sech Sech],
                                          %i[csch Csch],
                                          %i[coth Coth],
                                          %i[arcsin Arcsin],
                                          %i[arccos Arccos],
                                          %i[arctan Arctan],
                                          %i[arcsec Arcsec],
                                          %i[arccsc Arccsc],
                                          %i[arccot Arccot],
                                          %i[arcsinh Arcsinh],
                                          %i[arccosh Arccosh],
                                          %i[arctanh Arctanh],
                                          %i[arcsech Arcsech],
                                          %i[arccsch Arccsch],
                                          %i[arccoth Arccoth],
                                          %i[exp Exp],
                                          %i[ln Ln],
                                          %i[log Log],
                                          %i[logbase Logbase],
                                          # Constants (15 - uses True/False not Mtrue/Mfalse)
                                          %i[integers Integers],
                                          %i[reals Reals],
                                          %i[rationals Rationals],
                                          %i[naturalnumbers Naturalnumbers],
                                          %i[complexes Complexes],
                                          %i[primes Primes],
                                          %i[exponentiale Exponentiale],
                                          %i[imaginaryi Imaginaryi],
                                          %i[notanumber Notanumber],
                                          %i[true True],
                                          %i[false False],
                                          %i[emptyset Emptyset],
                                          %i[pi Pi],
                                          %i[eulergamma Eulergamma],
                                          %i[infinity Infinity],
                                          # Linear Algebra (9)
                                          %i[vector Vector],
                                          %i[matrix Matrix],
                                          %i[matrixrow Matrixrow],
                                          %i[determinant Determinant],
                                          %i[transpose Transpose],
                                          %i[selector Selector],
                                          %i[vectorproduct Vectorproduct],
                                          %i[scalarproduct Scalarproduct],
                                          %i[outerproduct Outerproduct],
                                          # Statistics (7)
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
