/// Operations declared on `StaticBigInt` by the Swift standard library.
extension StaticBigInt {

  /// Indicates the value's sign.
  func signum() -> Int

  /// Returns the minimal number of bits in this value's binary representation, including the sign bit, and excluding the sign extension.
  var bitWidth: Int

  /// Read the property `StaticBigInt.debugDescription` for a value of type `String`.
  var debugDescription: String

  /// Read the property `StaticBigInt.customMirror` for a value of type `Mirror`.
  var customMirror: Mirror

}
