/// Typst operations available through `polygon.`.
#let polygon = (

  /// A regular polygon, defined by its size and number of vertices.
  /// ```typst
  /// #polygon.regular(
  /// fill: blue.lighten(80%),
  /// stroke: blue,
  /// size: 30pt,
  /// vertices: 3,
  /// )
  /// ```
  #let regular(fill: fill, stroke: stroke, size: size, vertices: vertices) = content

)
