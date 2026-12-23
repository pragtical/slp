/// Typst operations available through `version.`.
#let version = (

  /// Retrieves a component of a version.
  /// ```typst
  /// #version(1, 2, 3).at(0) \
  /// #version(1, 2, 3).at(3) \
  /// #version(1, 2, 3).at(-1)
  /// ```
  #let at(index) = int

)
