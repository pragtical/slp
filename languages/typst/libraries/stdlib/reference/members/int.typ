/// Typst operations available through `int.`.
#let int = (

  /// Calculates the sign of an integer.
  /// ```typst
  /// #(5).signum() \
  /// #(-5).signum() \
  /// #(0).signum()
  /// ```
  #let signum() = int

  /// Calculates the bitwise NOT of an integer.
  /// ```typst
  /// #4.bit-not() \
  /// #(-1).bit-not()
  /// ```
  #let bit-not() = int

  /// Calculates the bitwise AND between two integers.
  /// ```typst
  /// #128.bit-and(192)
  /// ```
  #let bit-and(rhs) = int

  /// Calculates the bitwise OR between two integers.
  /// ```typst
  /// #64.bit-or(32)
  /// ```
  #let bit-or(rhs) = int

  /// Calculates the bitwise XOR between two integers.
  /// ```typst
  /// #64.bit-xor(96)
  /// ```
  #let bit-xor(rhs) = int

  /// Shifts the operand's bits to the left by the specified amount.
  /// ```typst
  /// #33.bit-lshift(2) \
  /// #(-1).bit-lshift(3)
  /// ```
  #let bit-lshift(shift) = int

  /// Shifts the operand's bits to the right by the specified amount. Performs an arithmetic shift by default (extends the sign bit to the left, such that negative numbers stay negative), but that can be changed by the `logical` parameter.
  /// ```typst
  /// #64.bit-rshift(2) \
  /// #(-8).bit-rshift(2) \
  /// #(-8).bit-rshift(2, logical: true)
  /// ```
  #let bit-rshift(shift, logical: logical) = int

  /// Converts bytes to an integer.
  /// ```typst
  /// #int.from-bytes(bytes((0, 0, 0, 0, 0, 0, 0, 1))) \
  /// #int.from-bytes(bytes((1, 0, 0, 0, 0, 0, 0, 0)), endian: "big")
  /// ```
  #let from-bytes(bytes, endian: endian, signed: signed) = int

  /// Converts an integer to bytes.
  /// ```typst
  /// #array(10000.to-bytes(endian: "big")) \
  /// #array(10000.to-bytes(size: 4))
  /// ```
  #let to-bytes(endian: endian, size: size) = bytes

)
