/// Operations declared on `BinaryInteger` by the Swift standard library.
extension BinaryInteger {

  /// Call `BinaryInteger.signum` for a value of type `Self`.
  func signum() -> Self

  /// Call `BinaryInteger.quotientAndRemainder` for a value of type `(quotient: Self, remainder: Self)`.
  func quotientAndRemainder(dividingBy rhs: Self) -> (quotient: Self, remainder: Self)

  /// Call `BinaryInteger.isMultiple` for a value of type `Bool`.
  func isMultiple(of other: Self) -> Bool

  /// A textual representation of this value.
  var description: String

  /// Returns the distance from this value to the given value, expressed as a stride.
  func distance(to other: Self) -> Int

  /// Returns a value that is offset the specified distance from this value.
  func advanced(by n: Int) -> Self

}
