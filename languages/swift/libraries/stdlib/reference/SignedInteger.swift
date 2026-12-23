/// Operations declared on `SignedInteger` by the Swift standard library.
extension SignedInteger {

  /// A Boolean value indicating whether this type is a signed integer type.
  static var isSigned: Bool

  /// The maximum representable integer in this type.
  static var max: Self

  /// The minimum representable integer in this type.
  static var min: Self

  /// Call `SignedInteger.isMultiple` for a value of type `Bool`.
  func isMultiple(of other: Self) -> Bool

  /// Call `SignedInteger.dividingFullWidth` for a value of type `(quotient: Self, remainder: Self)`.
  func dividingFullWidth(_ dividend: (high: Self, low: Magnitude)) -> (quotient: Self, remainder: Self)

}
