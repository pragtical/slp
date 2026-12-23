/// Typst operations available through `math.`.
#let math = (

  /// Attaches an accent to a base.
  /// ```typst
  /// $grave(a) = accent(a, `)$ \
  /// $arrow(a) = accent(a, arrow)$ \
  /// $tilde(a) = accent(a, \u{0303})$
  /// ```
  #let accent(base, accent, size: size, dotless: dotless) = content

  /// A base with optional attachments.
  /// ```typst
  /// $ attach(
  /// Pi, t: alpha, b: beta,
  /// tl: 1, tr: 2+3, bl: 4+5, br: 6,
  /// ) $
  /// ```
  #let attach(base, t: t, b: b, tl: tl, bl: bl, tr: tr, br: br) = content

  /// Grouped primes.
  /// ```typst
  /// $ a'''_b = a^'''_b $
  /// ```
  #let primes(count) = content

  /// Forces a base to display attachments as scripts.
  /// ```typst
  /// $ scripts(sum)_1^2 != sum_1^2 $
  /// ```
  #let scripts(body) = content

  /// Forces a base to display attachments as limits.
  /// ```typst
  /// $ limits(A)_1^2 != A_1^2 $
  /// ```
  #let limits(body, inline: inline) = content

  /// Stretches a glyph.
  /// ```typst
  /// $ H stretch(=)^"define" U + p V $
  /// $ f : X stretch(->>, size: #150%)_"surjective" Y $
  /// $ x stretch(harpoons.ltrb, size: #3em) y
  /// stretch(\[, size: #150%) z $
  /// ```
  #let stretch(body, size: size) = content

  /// Displays a diagonal line over a part of an equation.
  /// ```typst
  /// >>> #set page(width: 140pt)
  /// Here, we can simplify:
  /// $ (a dot b dot cancel(x)) /
  /// cancel(x) $
  /// ```
  #let cancel(body, length: length, inverted: inverted, cross: cross, angle: angle, stroke: stroke, background: background) = content

  /// A mathematical equation.
  #let equation(block: block, numbering: numbering, number-align: number-align, supplement: supplement, alt: alt, body) = content

  /// A mathematical fraction.
  /// ```typst
  /// $ 1/2 < (x+1)/2 $
  /// $ ((x+1)) / 2 = frac(a, b) $
  /// ```
  #let frac(num, denom, style: style) = content

  /// A binomial expression.
  /// ```typst
  /// $ binom(n, k) $
  /// $ binom(n, k_1, k_2, k_3, ..., k_m) $
  /// ```
  #let binom(upper, ..lower) = content

  /// Scales delimiters.
  #let lr(size: size, body) = content

  /// Scales delimiters vertically to the nearest surrounding `{lr()}` group.
  /// ```typst
  /// $ { x mid(|) sum_(i=1)^n w_i abs(f_i (x)) < 1 } $
  /// ```
  #let mid(body) = content

  /// Floors an expression.
  /// ```typst
  /// $ floor(x/2) $
  /// ```
  #let floor(size: size, body) = content

  /// Ceils an expression.
  /// ```typst
  /// $ ceil(x/2) $
  /// ```
  #let ceil(size: size, body) = content

  /// Rounds an expression.
  /// ```typst
  /// $ round(x/2) $
  /// ```
  #let round(size: size, body) = content

  /// Takes the absolute value of an expression.
  /// ```typst
  /// $ abs(x/2) $
  /// ```
  #let abs(size: size, body) = content

  /// Takes the norm of an expression.
  /// ```typst
  /// $ norm(x/2) $
  /// ```
  #let norm(size: size, body) = content

  /// A column vector.
  /// ```typst
  /// $ vec(a, b, c) dot vec(1, 2, 3)
  /// = a + 2b + 3c $
  /// ```
  #let vec(delim: delim, align: align, gap: gap, ..children) = content

  /// A matrix.
  /// ```typst
  /// $ mat(
  /// 1, 2, ..., 10;
  /// 2, 2, ..., 10;
  /// dots.v, dots.v, dots.down, dots.v;
  /// 10, 10, ..., 10;
  /// ) $
  /// ```
  #let mat(delim: delim, align: align, augment: augment, gap: gap, row-gap: row-gap, column-gap: column-gap, ..rows) = content

  /// A case distinction.
  /// ```typst
  /// $ f(x, y) := cases(
  /// 1 "if" (x dot y)/2 <= 0,
  /// 2 "if" x "is even",
  /// 3 "if" x in NN,
  /// 4 "else",
  /// ) $
  /// ```
  #let cases(delim: delim, reverse: reverse, gap: gap, ..children) = content

  /// Forced use of a certain math class.
  /// ```typst
  /// #let loves = math.class(
  /// "relation",
  /// sym.suit.heart,
  /// )
  ///
  /// $x loves y and y loves 5$
  /// ```
  #let class(class, body) = content

  /// A text operator in an equation.
  /// ```typst
  /// $ tan x = (sin x)/(cos x) $
  /// $ op("custom",
  /// limits: #true)_(n->oo) n $
  /// ```
  #let op(text, limits: limits) = content

  /// A square root.
  /// ```typst
  /// $ sqrt(3 - 2 sqrt(2)) = sqrt(2) - 1 $
  /// ```
  #let sqrt(radicand) = content

  /// A general root.
  /// ```typst
  /// $ root(3, x) $
  /// ```
  #let root(index, radicand) = content

  /// Bold font style in math.
  /// ```typst
  /// $ bold(A) := B^+ $
  /// ```
  #let bold(body) = content

  /// Upright (non-italic) font style in math.
  /// ```typst
  /// $ upright(A) != A $
  /// ```
  #let upright(body) = content

  /// Italic font style in math.
  #let italic(body) = content

  /// Serif (roman) font style in math.
  #let serif(body) = content

  /// Sans-serif font style in math.
  /// ```typst
  /// $ sans(A B C) $
  /// ```
  #let sans(body) = content

  /// Calligraphic (chancery) font style in math.
  /// ```typst
  /// Let $cal(P)$ be the set of ...
  /// ```
  #let cal(body) = content

  /// Script (roundhand) font style in math.
  /// ```typst
  /// $scr(L)$ is not the set of linear
  /// maps $cal(L)$.
  /// ```
  #let scr(body) = content

  /// Fraktur font style in math.
  /// ```typst
  /// $ frak(P) $
  /// ```
  #let frak(body) = content

  /// Monospace font style in math.
  /// ```typst
  /// $ mono(x + y = z) $
  /// ```
  #let mono(body) = content

  /// Blackboard bold (double-struck) font style in math.
  /// ```typst
  /// $ bb(b) $
  /// $ bb(N) = NN $
  /// $ f: NN -> RR $
  /// ```
  #let bb(body) = content

  /// Forced display style in math.
  /// ```typst
  /// $sum_i x_i/2 = display(sum_i x_i/2)$
  /// ```
  #let display(body, cramped: cramped) = content

  /// Forced inline (text) style in math.
  /// ```typst
  /// $ sum_i x_i/2
  /// = inline(sum_i x_i/2) $
  /// ```
  #let inline(body, cramped: cramped) = content

  /// Forced script style in math.
  /// ```typst
  /// $sum_i x_i/2 = script(sum_i x_i/2)$
  /// ```
  #let script(body, cramped: cramped) = content

  /// Forced second script style in math.
  /// ```typst
  /// $sum_i x_i/2 = sscript(sum_i x_i/2)$
  /// ```
  #let sscript(body, cramped: cramped) = content

  /// A horizontal line under content.
  /// ```typst
  /// $ underline(1 + 2 + ... + 5) $
  /// ```
  #let underline(body) = content

  /// A horizontal line over content.
  /// ```typst
  /// $ overline(1 + 2 + ... + 5) $
  /// ```
  #let overline(body) = content

  /// A horizontal brace under content, with an optional annotation below.
  /// ```typst
  /// $ underbrace(0 + 1 + dots.c + n, n + 1 "numbers") $
  /// ```
  #let underbrace(body, annotation) = content

  /// A horizontal brace over content, with an optional annotation above.
  /// ```typst
  /// $ overbrace(0 + 1 + dots.c + n, n + 1 "numbers") $
  /// ```
  #let overbrace(body, annotation) = content

  /// A horizontal bracket under content, with an optional annotation below.
  /// ```typst
  /// $ underbracket(0 + 1 + dots.c + n, n + 1 "numbers") $
  /// ```
  #let underbracket(body, annotation) = content

  /// A horizontal bracket over content, with an optional annotation above.
  /// ```typst
  /// $ overbracket(0 + 1 + dots.c + n, n + 1 "numbers") $
  /// ```
  #let overbracket(body, annotation) = content

  /// A horizontal parenthesis under content, with an optional annotation below.
  /// ```typst
  /// $ underparen(0 + 1 + dots.c + n, n + 1 "numbers") $
  /// ```
  #let underparen(body, annotation) = content

  /// A horizontal parenthesis over content, with an optional annotation above.
  /// ```typst
  /// $ overparen(0 + 1 + dots.c + n, n + 1 "numbers") $
  /// ```
  #let overparen(body, annotation) = content

  /// A horizontal tortoise shell bracket under content, with an optional annotation below.
  /// ```typst
  /// $ undershell(0 + 1 + dots.c + n, n + 1 "numbers") $
  /// ```
  #let undershell(body, annotation) = content

  /// A horizontal tortoise shell bracket over content, with an optional annotation above.
  /// ```typst
  /// $ overshell(0 + 1 + dots.c + n, n + 1 "numbers") $
  /// ```
  #let overshell(body, annotation) = content

)
