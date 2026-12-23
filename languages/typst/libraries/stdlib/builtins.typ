/// Position a block within the available space. For example, `#align(center)[Title]` centers its content horizontally.
#let align(alignment, body) = content

/// Lay out cells in rows and columns. Specify column widths with an array such as `(auto, 1fr)` and use `gutter` for gaps.
#let grid(columns, rows, gutter, children...) = content

/// Lay out tabular data with cell borders. Use `table.header` to mark header rows and repeat them on later pages.
#let table(columns, rows, children...) = content

/// Make a block-level container with independent spacing, width and height. Set `breakable: false` to keep it together.
#let block(body, width: auto, height: auto) = content

/// Insert an inline container. Use a width to reserve space within a line of text.
#let box(body, width: auto, height: auto) = content

/// Draw a rectangle. Set its dimensions and use `fill` to color its interior.
#let rect(width: auto, height: auto, fill: none) = content


/// Add a numbered note at the bottom of the page and insert the reference marker here.
#let footnote(body) = content

/// Cite a bibliography entry by label. Supply a supplement to specify a page or section.
#let cite(key, supplement: none) = content

/// Show literal text without processing markup. Supply a language such as `lang: "lua"` for syntax highlighting.
#let raw(text, lang: none) = content

/// Read a project file as text. Supply `encoding: none` to obtain the original bytes.
#let read(path, encoding: "utf8") = str
/// Generate a sequence of integers from the requested bounds.
#let range(start, end, step: 1) = array

/// Style inline text. A set rule such as `#set text(size: 10pt)` affects the subsequent content in scope.
#let text(body, font: auto, size: 11pt) = content

/// Create a numbered or unnumbered heading in the document structure. Use `level` to indicate nesting.
#let heading(body, level: auto) = content

/// Load an image relative to the source file. Specify one dimension to preserve the aspect ratio.
#let image(path, width: auto) = content

/// Link to a URL, label or document location. Use `#link("https://example.org")[Example]` to supply custom display text.
#let link(dest, body) = content

/// Enclose content in a rectangle. Set `inset` to leave space between the body and its border.
#let rect(body, width: auto, height: auto) = content

/// Wrap content with a caption and optional numbering. Add a label after the figure for cross-references.
#let figure(body, caption: none) = content

/// Configure the page size and margins. Use `#set page(paper: "a4")` to apply settings to subsequent pages.
#let page(body, paper: auto) = content
