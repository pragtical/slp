/// A bibliography / reference listing.
/// ```typst
/// This was already noted by
/// pirates long ago. @arrgh
///
/// Multiple sources say ...
/// @arrgh @netwok.
///
/// #bibliography("works.bib")
/// ```
#let bibliography(sources, title: title, full: full, style: style, target: target, group: group) = content

/// Cite a work from the bibliography.
#let cite(key, supplement: supplement, form: form, style: style) = content

/// A thematic break that separates sections of content.
/// ```typst
/// She left without a word.
/// #divider()
/// Three days later, she returned.
/// ```
#let divider() = content

/// Manages metadata and is used to add a document file to a bundle.
/// ```typst
/// #set document(title: [My doc])
///
/// Title is _not_ rendered, but
/// embedded in PDF metadata.
/// ```
#let document(path, format: format, title: title, author: author, description: description, keywords: keywords, date: date, body) = content

/// Emphasizes content by toggling italics.
/// ```typst
/// This is _emphasized._ \
/// This is #emph[too.]
///
/// #show emph: it => {
/// text(blue, it.body)
/// }
///
/// This is _emphasized_ differently.
/// ```
#let emph(body) = content

/// A numbered list.
#let enum(tight: tight, numbering: numbering, start: start, full: full, reversed: reversed, indent: indent, body-indent: body-indent, spacing: spacing, number-align: number-align, ..children) = content

/// A figure with an optional caption.
/// ```typst
/// @glacier shows a glacier. Glaciers
/// are complex systems.
///
/// #figure(
/// image("glacier.jpg", width: 80%),
/// caption: [A curious figure.],
/// ) <glacier>
/// ```
#let figure(body, alt: alt, placement: placement, scope: scope, caption: caption, kind: kind, supplement: supplement, numbering: numbering, gap: gap, outlined: outlined) = content

/// A footnote.
/// ```typst
/// Check the docs for more details.
/// #footnote[https://typst.app/docs]
/// ```
#let footnote(numbering: numbering, body) = content

/// A form with interactive and fillable fields.
#let form(body, target: target) = content

/// A section heading.
/// ```typst
/// #set heading(numbering: "1.a)")
///
/// = Introduction
/// In recent years, ...
///
/// == Preliminaries
/// To start, ...
/// ```
#let heading(level: level, depth: depth, offset: offset, numbering: numbering, supplement: supplement, outlined: outlined, bookmarked: bookmarked, hanging-indent: hanging-indent, body) = content

/// Links to a URL or a location in the document.
/// ```typst
/// #show link: underline
///
/// https://example.com \
///
/// #link("https://example.com") \
/// #link("https://example.com")[
/// See example.com
/// ]
/// ```
#let link(dest, body) = content

/// A bullet list.
#let list(tight: tight, marker: marker, indent: indent, body-indent: body-indent, spacing: spacing, marker-align: marker-align, ..children) = content

/// Applies a numbering to a sequence of numbers.
/// ```typst
/// #numbering("1.1)", 1, 2, 3) \
/// #numbering("1.a.i", 1, 2) \
/// #numbering("I – 1", 12, 2) \
/// #numbering(
/// (..nums) => nums
/// .pos()
/// .map(str)
/// .join(".") + ")",
/// 1, 2, 3,
/// )
/// ```
#let numbering(numbering, ..numbers) = value

/// A table of contents, figures, or other elements.
/// ```typst
/// #set heading(numbering: "1.")
/// #outline()
///
/// = Introduction
/// #lorem(5)
///
/// = Methods
/// == Setup
/// #lorem(10)
/// ```
#let outline(title: title, target: target, depth: depth, indent: indent) = content

/// A logical subdivison of textual content.
#let par(leading: leading, spacing: spacing, justify: justify, justification-limits: justification-limits, linebreaks: linebreaks, first-line-indent: first-line-indent, hanging-indent: hanging-indent, body) = content

/// A paragraph break.
/// ```typst
/// #for i in range(3) {
/// [Blind text #i: ]
/// lorem(5)
/// parbreak()
/// }
/// ```
#let parbreak() = content

/// Displays a quote alongside an optional attribution.
#let quote(block: block, quotes: quotes, attribution: attribution, body) = content

/// A reference to a label or bibliography.
#let ref(target, supplement: supplement, form: form) = content

/// Strongly emphasizes content by increasing the font weight.
/// ```typst
/// This is *strong.* \
/// This is #strong[too.] \
///
/// #show strong: set text(red)
/// And this is *evermore.*
/// ```
#let strong(delta: delta, body) = content

/// A table of items.
#let table(columns: columns, rows: rows, gutter: gutter, column-gutter: column-gutter, row-gutter: row-gutter, inset: inset, align: align, fill: fill, stroke: stroke, ..children) = content

/// A list of terms and their descriptions.
/// ```typst
/// / Ligature: A merged glyph.
/// / Kerning: A spacing adjustment
/// between two adjacent letters.
/// ```
#let terms(tight: tight, separator: separator, indent: indent, hanging-indent: hanging-indent, spacing: spacing, ..children) = content

/// A document title.
/// ```typst
/// #set document(
/// title: [Interstellar Mail Delivery]
/// )
///
/// #title()
///
/// = Introduction
/// In recent years, ...
/// ```
#let title(body) = content
