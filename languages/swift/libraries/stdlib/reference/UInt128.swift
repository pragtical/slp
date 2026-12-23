/// Operations declared on `UInt128` by the Swift standard library.
extension UInt128 {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A mirror that reflects the `UInt128` instance.
  var customMirror: Mirror

  /// Access the type member `UInt128.zero`.
  static var zero: Self

  /// Access the type member `UInt128.min`.
  static var min: Self

  /// Access the type member `UInt128.max`.
  static var max: Self

  /// Call `UInt128.hash`.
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

  /// Read the property `UInt128.magnitude` for a value of type `Self`.
  var magnitude: Self

  /// Read the property `UInt128.words` for a value of type `Words`.
  var words: Words

  /// Read the property `UInt128.trailingZeroBitCount` for a value of type `Int`.
  var trailingZeroBitCount: Int

  /// Read the property `UInt128.count` for a value of type `Int`.
  var count: Int

  /// Read the property `UInt128.startIndex` for a value of type `Int`.
  var startIndex: Int

  /// Read the property `UInt128.endIndex` for a value of type `Int`.
  var endIndex: Int

  /// Read the property `UInt128.indices` for a value of type `Indices`.
  var indices: Indices

  /// Call `UInt128.index` for a value of type `Int`.
  func index(after i: Int) -> Int

  /// Call `UInt128.index` for a value of type `Int`.
  func index(before i: Int) -> Int

  /// Access the type member `UInt128.bitWidth`.
  static var bitWidth: Int

  /// Read the property `UInt128.nonzeroBitCount` for a value of type `Int`.
  var nonzeroBitCount: Int

  /// Read the property `UInt128.leadingZeroBitCount` for a value of type `Int`.
  var leadingZeroBitCount: Int

  /// Read the property `UInt128.byteSwapped` for a value of type `Self`.
  var byteSwapped: Self

}
