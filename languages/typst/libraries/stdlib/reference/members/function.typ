/// Typst operations available through `function.`.
#let function = (

  /// Returns a new function that has the given arguments pre-applied.
  #let with(..arguments) = function

  /// Returns a selector that filters for elements belonging to this function whose fields have the values of the given arguments.
  /// ```typst
  /// #show heading.where(level: 2): set text(blue)
  /// = Section
  /// == Subsection
  /// === Sub-subsection
  /// ```
  #let where(..fields) = selector

)
