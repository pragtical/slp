import std/htmlgen

## Do yourself a favor and import the module as `from std/htmlgen import nil` and then fully qualify the macros.
module htmlgen

  ## Generates the HTML `a` element.
  macro a*(e: varargs[untyped]): untyped

  ## Generates the HTML `abbr` element.
  macro abbr*(e: varargs[untyped]): untyped

  ## Generates the HTML `address` element.
  macro address*(e: varargs[untyped]): untyped

  ## Generates the HTML `area` element.
  macro area*(e: varargs[untyped]): untyped

  ## Generates the HTML `article` element.
  macro article*(e: varargs[untyped]): untyped

  ## Generates the HTML `aside` element.
  macro aside*(e: varargs[untyped]): untyped

  ## Generates the HTML `audio` element.
  macro audio*(e: varargs[untyped]): untyped

  ## Generates the HTML `b` element.
  macro b*(e: varargs[untyped]): untyped

  ## Generates the HTML `base` element.
  macro base*(e: varargs[untyped]): untyped

  ## Generates the HTML `bdi` element.
  macro bdi*(e: varargs[untyped]): untyped

  ## Generates the HTML `bdo` element.
  macro bdo*(e: varargs[untyped]): untyped

  ## Generates the HTML `big` element.
  macro big*(e: varargs[untyped]): untyped

  ## Generates the HTML `blockquote` element.
  macro blockquote*(e: varargs[untyped]): untyped

  ## Generates the HTML `body` element.
  macro body*(e: varargs[untyped]): untyped

  ## Generates the HTML `br` element.
  macro br*(e: varargs[untyped]): untyped

  ## Generates the HTML `button` element.
  macro button*(e: varargs[untyped]): untyped

  ## Generates the HTML `canvas` element.
  macro canvas*(e: varargs[untyped]): untyped

  ## Generates the HTML `caption` element.
  macro caption*(e: varargs[untyped]): untyped

  ## Generates the HTML `center` element.
  macro center*(e: varargs[untyped]): untyped

  ## Generates the HTML `cite` element.
  macro cite*(e: varargs[untyped]): untyped

  ## Generates the HTML `code` element.
  macro code*(e: varargs[untyped]): untyped

  ## Generates the HTML `col` element.
  macro col*(e: varargs[untyped]): untyped

  ## Generates the HTML `colgroup` element.
  macro colgroup*(e: varargs[untyped]): untyped

  ## Generates the HTML `data` element.
  macro data*(e: varargs[untyped]): untyped

  ## Generates the HTML `datalist` element.
  macro datalist*(e: varargs[untyped]): untyped

  ## Generates the HTML `dd` element.
  macro dd*(e: varargs[untyped]): untyped

  ## Generates the HTML `del` element.
  macro del*(e: varargs[untyped]): untyped

  ## Generates the HTML `details` element.
  macro details*(e: varargs[untyped]): untyped

  ## Generates the HTML `dfn` element.
  macro dfn*(e: varargs[untyped]): untyped

  ## Generates the HTML `dialog` element.
  macro dialog*(e: varargs[untyped]): untyped

  ## Generates the HTML `dl` element.
  macro dl*(e: varargs[untyped]): untyped

  ## Generates the HTML `dt` element.
  macro dt*(e: varargs[untyped]): untyped

  ## Generates the HTML `em` element.
  macro em*(e: varargs[untyped]): untyped

  ## Generates the HTML `embed` element.
  macro embed*(e: varargs[untyped]): untyped

  ## Generates the HTML `fieldset` element.
  macro fieldset*(e: varargs[untyped]): untyped

  ## Generates the HTML `figure` element.
  macro figure*(e: varargs[untyped]): untyped

  ## Generates the HTML `figcaption` element.
  macro figcaption*(e: varargs[untyped]): untyped

  ## Generates the HTML `footer` element.
  macro footer*(e: varargs[untyped]): untyped

  ## Generates the HTML `form` element.
  macro form*(e: varargs[untyped]): untyped

  ## Generates the HTML `h1` element.
  macro h1*(e: varargs[untyped]): untyped

  ## Generates the HTML `h2` element.
  macro h2*(e: varargs[untyped]): untyped

  ## Generates the HTML `h3` element.
  macro h3*(e: varargs[untyped]): untyped

  ## Generates the HTML `h4` element.
  macro h4*(e: varargs[untyped]): untyped

  ## Generates the HTML `h5` element.
  macro h5*(e: varargs[untyped]): untyped

  ## Generates the HTML `h6` element.
  macro h6*(e: varargs[untyped]): untyped

  ## Generates the HTML `head` element.
  macro head*(e: varargs[untyped]): untyped

  ## Generates the HTML `header` element.
  macro header*(e: varargs[untyped]): untyped

  ## Generates the HTML `html` element.
  macro html*(e: varargs[untyped]): untyped

  ## Generates the HTML `hr` element.
  macro hr*(): untyped

  ## Generates the HTML `i` element.
  macro i*(e: varargs[untyped]): untyped

  ## Generates the HTML `iframe` element.
  macro iframe*(e: varargs[untyped]): untyped

  ## Generates the HTML `img` element.
  macro img*(e: varargs[untyped]): untyped

  ## Generates the HTML `input` element.
  macro input*(e: varargs[untyped]): untyped

  ## Generates the HTML `ins` element.
  macro ins*(e: varargs[untyped]): untyped

  ## Generates the HTML `kbd` element.
  macro kbd*(e: varargs[untyped]): untyped

  ## Generates the HTML `keygen` element.
  macro keygen*(e: varargs[untyped]): untyped

  ## Generates the HTML `label` element.
  macro label*(e: varargs[untyped]): untyped

  ## Generates the HTML `legend` element.
  macro legend*(e: varargs[untyped]): untyped

  ## Generates the HTML `li` element.
  macro li*(e: varargs[untyped]): untyped

  ## Generates the HTML `link` element.
  macro link*(e: varargs[untyped]): untyped

  ## Generates the HTML `main` element.
  macro main*(e: varargs[untyped]): untyped

  ## Generates the HTML `map` element.
  macro map*(e: varargs[untyped]): untyped

  ## Generates the HTML `mark` element.
  macro mark*(e: varargs[untyped]): untyped

  ## Generates the HTML `marquee` element.
  macro marquee*(e: varargs[untyped]): untyped

  ## Generates the HTML `meta` element.
  macro meta*(e: varargs[untyped]): untyped

  ## Generates the HTML `meter` element.
  macro meter*(e: varargs[untyped]): untyped

  ## Generates the HTML `nav` element.
  macro nav*(e: varargs[untyped]): untyped

  ## Generates the HTML `noscript` element.
  macro noscript*(e: varargs[untyped]): untyped

  ## Generates the HTML `ol` element.
  macro ol*(e: varargs[untyped]): untyped

  ## Generates the HTML `optgroup` element.
  macro optgroup*(e: varargs[untyped]): untyped

  ## Generates the HTML `option` element.
  macro option*(e: varargs[untyped]): untyped

  ## Generates the HTML `output` element.
  macro output*(e: varargs[untyped]): untyped

  ## Generates the HTML `p` element.
  macro p*(e: varargs[untyped]): untyped

  ## Generates the HTML `param` element.
  macro param*(e: varargs[untyped]): untyped

  ## Generates the HTML `picture` element.
  macro picture*(e: varargs[untyped]): untyped

  ## Generates the HTML `pre` element.
  macro pre*(e: varargs[untyped]): untyped

  ## Generates the HTML `progress` element.
  macro progress*(e: varargs[untyped]): untyped

  ## Generates the HTML `q` element.
  macro q*(e: varargs[untyped]): untyped

  ## Generates the HTML `rb` element.
  macro rb*(e: varargs[untyped]): untyped

  ## Generates the HTML `rp` element.
  macro rp*(e: varargs[untyped]): untyped

  ## Generates the HTML `rt` element.
  macro rt*(e: varargs[untyped]): untyped

  ## Generates the HTML `rtc` element.
  macro rtc*(e: varargs[untyped]): untyped

  ## Generates the HTML `ruby` element.
  macro ruby*(e: varargs[untyped]): untyped

  ## Generates the HTML `s` element.
  macro s*(e: varargs[untyped]): untyped

  ## Generates the HTML `samp` element.
  macro samp*(e: varargs[untyped]): untyped

  ## Generates the HTML `script` element.
  macro script*(e: varargs[untyped]): untyped

  ## Generates the HTML `section` element.
  macro section*(e: varargs[untyped]): untyped

  ## Generates the HTML `select` element.
  macro select*(e: varargs[untyped]): untyped

  ## Generates the HTML `slot` element.
  macro slot*(e: varargs[untyped]): untyped

  ## Generates the HTML `small` element.
  macro small*(e: varargs[untyped]): untyped

  ## Generates the HTML `source` element.
  macro source*(e: varargs[untyped]): untyped

  ## Generates the HTML `span` element.
  macro span*(e: varargs[untyped]): untyped

  ## Generates the HTML `strong` element.
  macro strong*(e: varargs[untyped]): untyped

  ## Generates the HTML `style` element.
  macro style*(e: varargs[untyped]): untyped

  ## Generates the HTML `sub` element.
  macro sub*(e: varargs[untyped]): untyped

  ## Generates the HTML `summary` element.
  macro summary*(e: varargs[untyped]): untyped

  ## Generates the HTML `sup` element.
  macro sup*(e: varargs[untyped]): untyped

  ## Generates the HTML `table` element.
  macro table*(e: varargs[untyped]): untyped

  ## Generates the HTML `tbody` element.
  macro tbody*(e: varargs[untyped]): untyped

  ## Generates the HTML `td` element.
  macro td*(e: varargs[untyped]): untyped

  ## Generates the HTML `textarea` element.
  macro textarea*(e: varargs[untyped]): untyped

  ## Generates the HTML `tfoot` element.
  macro tfoot*(e: varargs[untyped]): untyped

  ## Generates the HTML `th` element.
  macro th*(e: varargs[untyped]): untyped

  ## Generates the HTML `thead` element.
  macro thead*(e: varargs[untyped]): untyped

  ## Generates the HTML `time` element.
  macro time*(e: varargs[untyped]): untyped

  ## Generates the HTML `title` element.
  macro title*(e: varargs[untyped]): untyped

  ## Generates the HTML `tr` element.
  macro tr*(e: varargs[untyped]): untyped

  ## Generates the HTML `track` element.
  macro track*(e: varargs[untyped]): untyped

  ## Generates the HTML `tt` element.
  macro tt*(e: varargs[untyped]): untyped

  ## Generates the HTML `u` element.
  macro u*(e: varargs[untyped]): untyped

  ## Generates the HTML `ul` element.
  macro ul*(e: varargs[untyped]): untyped

  ## Generates the HTML `video` element.
  macro video*(e: varargs[untyped]): untyped

  ## Generates the HTML `wbr` element.
  macro wbr*(e: varargs[untyped]): untyped

  ## Generates the HTML `portal` element.
  macro portal*(e: varargs[untyped]): untyped

  ## Generates the HTML `math` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/math#Examples
  macro math*(e: varargs[untyped]): untyped

  ## Generates the HTML `maction` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/maction
  macro maction*(e: varargs[untyped]): untyped

  ## Generates the HTML `menclose` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/menclose
  macro menclose*(e: varargs[untyped]): untyped

  ## Generates the HTML `merror` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/merror
  macro merror*(e: varargs[untyped]): untyped

  ## Generates the HTML `mfenced` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mfenced
  macro mfenced*(e: varargs[untyped]): untyped

  ## Generates the HTML `mfrac` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mfrac
  macro mfrac*(e: varargs[untyped]): untyped

  ## Generates the HTML `mglyph` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mglyph
  macro mglyph*(e: varargs[untyped]): untyped

  ## Generates the HTML `mi` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mi
  macro mi*(e: varargs[untyped]): untyped

  ## Generates the HTML `mlabeledtr` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mlabeledtr
  macro mlabeledtr*(e: varargs[untyped]): untyped

  ## Generates the HTML `mmultiscripts` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mmultiscripts
  macro mmultiscripts*(e: varargs[untyped]): untyped

  ## Generates the HTML `mn` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mn
  macro mn*(e: varargs[untyped]): untyped

  ## Generates the HTML `mo` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mo
  macro mo*(e: varargs[untyped]): untyped

  ## Generates the HTML `mover` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mover
  macro mover*(e: varargs[untyped]): untyped

  ## Generates the HTML `mpadded` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mpadded
  macro mpadded*(e: varargs[untyped]): untyped

  ## Generates the HTML `mphantom` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mphantom
  macro mphantom*(e: varargs[untyped]): untyped

  ## Generates the HTML `mroot` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mroot
  macro mroot*(e: varargs[untyped]): untyped

  ## Generates the HTML `mrow` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mrow
  macro mrow*(e: varargs[untyped]): untyped

  ## Generates the HTML `ms` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/ms
  macro ms*(e: varargs[untyped]): untyped

  ## Generates the HTML `mspace` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mspace
  macro mspace*(e: varargs[untyped]): untyped

  ## Generates the HTML `msqrt` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/msqrt
  macro msqrt*(e: varargs[untyped]): untyped

  ## Generates the HTML `mstyle` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mstyle
  macro mstyle*(e: varargs[untyped]): untyped

  ## Generates the HTML `msub` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/msub
  macro msub*(e: varargs[untyped]): untyped

  ## Generates the HTML `msubsup` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/msubsup
  macro msubsup*(e: varargs[untyped]): untyped

  ## Generates the HTML `msup` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/msup
  macro msup*(e: varargs[untyped]): untyped

  ## Generates the HTML `mtable` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mtable
  macro mtable*(e: varargs[untyped]): untyped

  ## Generates the HTML `mtd` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mtd
  macro mtd*(e: varargs[untyped]): untyped

  ## Generates the HTML `mtext` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/mtext
  macro mtext*(e: varargs[untyped]): untyped

  ## Generates the HTML `munder` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/munder
  macro munder*(e: varargs[untyped]): untyped

  ## Generates the HTML `munderover` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/munderover
  macro munderover*(e: varargs[untyped]): untyped

  ## Generates the HTML `semantics` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/semantics
  macro semantics*(e: varargs[untyped]): untyped

  ## Generates the HTML `annotation` element. MathML https://wikipedia.org/wiki/MathML https://developer.mozilla.org/en-US/docs/Web/MathML/Element/semantics
  macro annotation*(e: varargs[untyped]): untyped
