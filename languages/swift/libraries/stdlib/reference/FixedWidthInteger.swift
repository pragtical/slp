/// Operations declared on `FixedWidthInteger` by the Swift standard library.
extension FixedWidthInteger {

  /// Read the property `FixedWidthInteger.bitWidth` for a value of type `Int`.
  var bitWidth: Int

  /// Read the property `FixedWidthInteger.littleEndian` for a value of type `Self`.
  var littleEndian: Self

  /// Read the property `FixedWidthInteger.bigEndian` for a value of type `Self`.
  var bigEndian: Self

  /// Call `FixedWidthInteger.multipliedFullWidth` for a value of type `(high: Self, low: Magnitude)`.
  func multipliedFullWidth(by other: Self) -> (high: Self, low: Magnitude)

  /// Returns a random value within the specified range, using the given generator as a source for randomness.
  static func random(in range: Range<Self>, using generator: inout T) -> Self

  /// Returns a random value within the specified range.
  static func random(in range: Range<Self>) -> Self

  /// Returns a random value within the specified range, using the given generator as a source for randomness.
  static func random(in range: ClosedRange<Self>, using generator: inout T) -> Self

  /// Returns a random value within the specified range.
  static func random(in range: ClosedRange<Self>) -> Self

}
