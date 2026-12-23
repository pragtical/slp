/// Operations declared on `UnsignedInteger` by the Swift standard library.
extension UnsignedInteger {

  /// The magnitude of this value.
  var magnitude: Self

  /// A Boolean value indicating whether this type is a signed integer type.
  static var isSigned: Bool

  /// The maximum representable integer in this type.
  static var max: Self

  /// The minimum representable integer in this type.
  static var min: Self

  /// Call `UnsignedInteger.dividingFullWidth` for a value of type `(quotient: Self, remainder: Self)`.
  func dividingFullWidth(_ dividend: (high: Self, low: Magnitude)) -> (quotient: Self, remainder: Self)

}
