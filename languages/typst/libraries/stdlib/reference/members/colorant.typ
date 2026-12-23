/// Typst operations available through `colorant.`.
#let colorant = (

  /// Creates a spot color at a specific tint of this colorant.
  /// ```typst
  /// #let pantone = color.spot(
  /// "PANTONE 2221 C",
  /// rgb("#239dad")
  /// )
  ///
  /// #square(fill: pantone.tint(100%))
  /// #square(fill: pantone.tint(70%))
  /// #square(fill: pantone.tint(40%))
  /// ```
  #let tint(value) = color

)
