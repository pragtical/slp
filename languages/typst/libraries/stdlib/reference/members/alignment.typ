/// Typst operations available through `alignment.`.
#let alignment = (

  /// The axis this alignment belongs to. - `{"horizontal"}` for `start`, `left`, `center`, `right`, and `end` - `{"vertical"}` for `top`, `horizon`, and `bottom` - `{none}` for 2-dimensional alignments
  /// ```typst
  /// #left.axis() \
  /// #bottom.axis()
  /// ```
  #let axis() = value

  /// The inverse alignment.
  /// ```typst
  /// #top.inv() \
  /// #left.inv() \
  /// #center.inv() \
  /// #(left + bottom).inv()
  /// ```
  #let inv() = alignment

)
