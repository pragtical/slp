/// Typst operations available through `direction.`.
#let direction = (

  /// Returns a direction from a starting point.
  /// ```typst
  /// #direction.from(left) \
  /// #direction.from(right) \
  /// #direction.from(top) \
  /// #direction.from(bottom)
  /// ```
  #let from(side) = direction

  /// Returns a direction from an end point.
  /// ```typst
  /// #direction.to(left) \
  /// #direction.to(right) \
  /// #direction.to(top) \
  /// #direction.to(bottom)
  /// ```
  #let to(side) = direction

  /// The axis this direction belongs to, either `{"horizontal"}` or `{"vertical"}`.
  /// ```typst
  /// #ltr.axis() \
  /// #ttb.axis()
  /// ```
  #let axis() = axis

  /// The corresponding sign, for use in calculations.
  /// ```typst
  /// #ltr.sign() \
  /// #rtl.sign() \
  /// #ttb.sign() \
  /// #btt.sign()
  /// ```
  #let sign() = int

  /// The starting point of this direction.
  /// ```typst
  /// #ltr.start() \
  /// #rtl.start() \
  /// #ttb.start() \
  /// #btt.start()
  /// ```
  #let start() = side

  /// The end point of this direction.
  /// ```typst
  /// #ltr.end() \
  /// #rtl.end() \
  /// #ttb.end() \
  /// #btt.end()
  /// ```
  #let end() = side

  /// The inverse (opposite) direction.
  /// ```typst
  /// #ltr.inv() \
  /// #rtl.inv() \
  /// #ttb.inv() \
  /// #btt.inv()
  /// ```
  #let inv() = direction

)
