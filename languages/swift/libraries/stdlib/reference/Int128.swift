/// Operations declared on `Int128` by the Swift standard library.
extension Int128 {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// Access the type member `Int128.zero`.
  static var zero: Self

  /// Access the type member `Int128.min`.
  static var min: Self

  /// Access the type member `Int128.max`.
  static var max: Self

  /// Call `Int128.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Returns the result of `self + other`, along with a Boolean value that indicates whether overflow occurred in the operation.
  func addingReportingOverflow(_ other: Self) -> (partialValue: Self, overflow: Bool)

  /// Returns the result of `self - other`, along with a Boolean value that indicates whether overflow occurred in the operation.
  func subtractingReportingOverflow(_ other: Self) -> (partialValue: Self, overflow: Bool)

  /// Returns the result of `self * other`, along with a Boolean value that indicates whether overflow occurred in the operation.
  func multipliedReportingOverflow(by other: Self) -> (partialValue: Self, overflow: Bool)

  /// Returns the result of `self / other`, along with a Boolean value that indicates whether overflow occurred in the operation.
  func dividedReportingOverflow(by other: Self) -> (partialValue: Self, overflow: Bool)

  /// Returns the result of `self % other`, along with a Boolean value that indicates whether overflow occurred in the operation.
  func remainderReportingOverflow(dividingBy other: Self) -> (partialValue: Self, overflow: Bool)

  /// Read the property `Int128.magnitude` for a value of type `Magnitude`.
  var magnitude: Magnitude

  /// Read the property `Int128.words` for a value of type `UInt128.Words`.
  var words: UInt128.Words

  /// Read the property `Int128.trailingZeroBitCount` for a value of type `Int`.
  var trailingZeroBitCount: Int

  /// Access the type member `Int128.bitWidth`.
  static var bitWidth: Int

  /// Read the property `Int128.nonzeroBitCount` for a value of type `Int`.
  var nonzeroBitCount: Int

  /// Read the property `Int128.leadingZeroBitCount` for a value of type `Int`.
  var leadingZeroBitCount: Int

  /// Read the property `Int128.byteSwapped` for a value of type `Self`.
  var byteSwapped: Self

  /// A mirror that reflects the `Int128` instance.
  var customMirror: Mirror

}
