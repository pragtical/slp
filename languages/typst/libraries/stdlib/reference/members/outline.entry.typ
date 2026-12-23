/// Typst operations available through `outline.entry.`.
#let outline.entry = (

  /// A helper function for producing an indented entry layout: Lays out a prefix and the rest of the entry in an indent-aware way.
  #let indented(prefix, inner, gap: gap) = content

  /// Formats the element's numbering (if any).
  #let prefix() = value

  /// Creates the default inner content of the entry.
  #let inner() = content

  /// The content which is displayed in place of the referred element at its entry in the outline. For a heading, this is its @heading.body[`body`]; for a figure a caption and for equations, it is empty.
  #let body() = content

  /// The page number of this entry's element, formatted with the numbering set for the referenced page.
  #let page() = content

)
