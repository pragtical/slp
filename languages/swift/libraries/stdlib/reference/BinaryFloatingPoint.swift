/// Operations declared on `BinaryFloatingPoint` by the Swift standard library.
extension BinaryFloatingPoint {

  /// Access the type member `BinaryFloatingPoint.radix`.
  static var radix: Int

  /// Call `BinaryFloatingPoint.isTotallyOrdered` for a value of type `Bool`.
  func isTotallyOrdered(belowOrEqualTo other: Self) -> Bool

  /// Returns a random value within the specified range, using the given generator as a source for randomness.
  static func random(in range: Range<Self>, using generator: inout T) -> Self

  /// Returns a random value within the specified range.
  static func random(in range: Range<Self>) -> Self

  /// Returns a random value within the specified range, using the given generator as a source for randomness.
  static func random(in range: ClosedRange<Self>, using generator: inout T) -> Self

  /// Returns a random value within the specified range.
  static func random(in range: ClosedRange<Self>) -> Self

}
