/// Typst operations available through `float.`.
#let float = (

  /// Checks if a float is not a number.
  /// ```typst
  /// #float.is-nan(0) \
  /// #float.is-nan(1) \
  /// #float.is-nan(float.nan)
  /// ```
  #let is-nan() = bool

  /// Checks if a float is infinite.
  /// ```typst
  /// #float.is-infinite(0) \
  /// #float.is-infinite(1) \
  /// #float.is-infinite(float.inf)
  /// ```
  #let is-infinite() = bool

  /// Calculates the sign of a floating point number.
  /// ```typst
  /// #(5.0).signum() \
  /// #(-5.0).signum() \
  /// #(0.0).signum() \
  /// #float.nan.signum()
  /// ```
  #let signum() = float

  /// Interprets bytes as a float.
  /// ```typst
  /// #float.from-bytes(bytes((0, 0, 0, 0, 0, 0, 240, 63))) \
  /// #float.from-bytes(bytes((63, 240, 0, 0, 0, 0, 0, 0)), endian: "big")
  /// ```
  #let from-bytes(bytes, endian: endian) = float

  /// Converts a float to bytes.
  /// ```typst
  /// #array(1.0.to-bytes(endian: "big")) \
  /// #array(1.0.to-bytes())
  /// ```
  #let to-bytes(endian: endian, size: size) = bytes

)
