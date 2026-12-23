/// Typst operations available through `length.`.
#let length = (

  /// Converts this length to points.
  #let pt() = float

  /// Converts this length to millimeters.
  #let mm() = float

  /// Converts this length to centimeters.
  #let cm() = float

  /// Converts this length to inches.
  #let inches() = float

  /// Resolve this length to an absolute length.
  #let to-absolute() = length

)
