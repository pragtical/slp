/// Aligns content horizontally and vertically.
#let align(alignment, body) = content

/// Separates a region into multiple equally sized columns.
/// ```typst
/// #columns(2, gutter: 8pt)[
/// This text is in the
/// first column.
///
/// #colbreak()
///
/// This text is in the
/// second column.
/// ]
/// ```
#let columns(count, gutter: gutter, balanced: balanced, separator: separator, body) = content

/// Forces a column break.
#let colbreak(weak: weak) = content

/// An inline-level container that sizes content.
/// ```typst
/// Refer to the docs
/// #box(
/// height: 9pt,
/// image("docs.svg")
/// )
/// for more information.
/// ```
#let box(width: width, height: height, baseline: baseline, fill: fill, stroke: stroke, radius: radius, inset: inset, outset: outset, clip: clip, body) = content

/// A block-level container.
/// ```typst
/// #set page(height: 100pt)
/// #block(
/// fill: luma(230),
/// inset: 8pt,
/// radius: 4pt,
/// lorem(30),
/// )
/// ```
#let block(width: width, height: height, breakable: breakable, fill: fill, stroke: stroke, radius: radius, inset: inset, outset: outset, spacing: spacing, above: above, below: below, clip: clip, sticky: sticky, body) = content

/// Arranges content in a grid.
#let grid(columns: columns, rows: rows, gutter: gutter, column-gutter: column-gutter, row-gutter: row-gutter, inset: inset, align: align, fill: fill, stroke: stroke, ..children) = content

/// Hides content without affecting layout.
/// ```typst
/// Hello Jane \
/// #hide[Hello] Joe
/// ```
#let hide(body) = content

/// Provides access to the current outer container's (or page's, if none) dimensions (width and height).
/// ```typst
/// #let text = lorem(30)
/// #layout(size => [
/// #let (height,) = measure(
/// width: size.width,
/// text,
/// )
/// This text is #height high with
/// the current page width: \
/// #text
/// ])
/// ```
#let layout(func) = content

/// Measures the layouted size of content.
/// ```typst
/// #let content = [Hello!]
/// #content
/// #set text(14pt)
/// #content
/// ```
#let measure(width: width, height: height, content) = dictionary

/// Adds spacing around content.
/// ```typst
/// #set align(center)
///
/// #pad(x: 16pt, image("typing.jpg"))
/// _Typing speeds can be
/// measured in words per minute._
/// ```
#let pad(left: left, top: top, right: right, bottom: bottom, x: x, y: y, rest: rest, body) = content

/// Layouts its child onto one or multiple pages.
/// ```typst
/// >>> #set page(margin: auto)
/// #set page("us-letter")
///
/// There you go, US friends!
/// ```
#let page(paper: paper, body) = content

/// A manual page break.
/// ```typst
/// The next page contains
/// more details on compound theory.
/// #pagebreak()
///
/// == Compound Theory
/// In 1984, the first ...
/// ```
#let pagebreak(weak: weak, to: to) = content

/// Places content relatively to its parent container.
#let place(alignment, scope: scope, float: float, clearance: clearance, dx: dx, dy: dy, body) = content

/// Repeats content to the available space.
/// ```typst
/// Sign on the dotted line:
/// #box(width: 1fr, repeat[.])
///
/// #set text(10pt)
/// #v(8pt, weak: true)
/// #align(right)[
/// Berlin, the 22nd of December, 2022
/// ]
/// ```
#let repeat(body, gap: gap, justify: justify) = content

/// Inserts horizontal spacing into a paragraph.
/// ```typst
/// First #h(1cm) Second \
/// First #h(30%) Second
/// ```
#let h(amount, weak: weak) = content

/// Inserts vertical spacing into a flow of blocks.
/// ```typst
/// #grid(
/// rows: 3cm,
/// columns: 6,
/// gutter: 1fr,
/// [A #parbreak() B],
/// [A #v(0pt) B],
/// [A #v(10pt) B],
/// [A #v(0pt, weak: true) B],
/// [A #v(40%, weak: true) B],
/// [A #v(1fr) B],
/// )
/// ```
#let v(amount, weak: weak) = content

/// Arranges content and spacing horizontally or vertically.
/// ```typst
/// #stack(
/// dir: ttb,
/// rect(width: 40pt),
/// rect(width: 120pt),
/// rect(width: 90pt),
/// )
/// ```
#let stack(dir: dir, spacing: spacing, ..children) = content

/// Moves content without affecting layout.
/// ```typst
/// #rect(inset: 0pt, fill: gray, move(
/// dx: 4pt, dy: 6pt,
/// rect(
/// inset: 8pt,
/// fill: white,
/// stroke: black,
/// [Abra cadabra]
/// )
/// ))
/// ```
#let move(dx: dx, dy: dy, body) = content

/// Rotates content without affecting layout.
/// ```typst
/// #stack(
/// dir: ltr,
/// spacing: 1fr,
/// ..range(16)
/// .map(i => rotate(24deg * i)[X]),
/// )
/// ```
#let rotate(angle, origin: origin, reflow: reflow, body) = content

/// Scales content without affecting layout.
/// ```typst
/// #set align(center)
/// #scale(x: -100%)[This is mirrored.]
/// #scale(x: -100%, reflow: true)[This is mirrored.]
/// ```
#let scale(factor, x: x, y: y, origin: origin, reflow: reflow, body) = content

/// Skews content.
/// ```typst
/// #skew(ax: -12deg)[
/// This is some fake italic text.
/// ]
/// ```
#let skew(ax: ax, ay: ay, origin: origin, reflow: reflow, body) = content
