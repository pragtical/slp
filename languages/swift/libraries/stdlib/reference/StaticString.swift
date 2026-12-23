/// Operations declared on `StaticString` by the Swift standard library.
extension StaticString {

  /// A pointer to a null-terminated sequence of UTF-8 code units.
  var utf8Start: UnsafePointer<UInt8>

  /// A single Unicode scalar value.
  var unicodeScalar: Unicode.Scalar

  /// The number of UTF-8 code units (excluding the null terminator).
  var utf8CodeUnitCount: Int

  /// A Boolean value that indicates whether the static string stores a pointer to a null-terminated sequence of UTF-8 code units.
  var hasPointerRepresentation: Bool

  /// A Boolean value that indicates whether the static string represents only ASCII code units (or an ASCII scalar value).
  var isASCII: Bool

  /// Invokes the given closure with a buffer containing the static string's UTF-8 code unit sequence (excluding the null terminator).
  func withUTF8Buffer(_ body: (UnsafeBufferPointer<UInt8>) -> R) -> R

  /// A textual representation of the static string.
  var description: String

  /// A textual representation of the static string, suitable for debugging.
  var debugDescription: String

  /// Read the property `StaticString.customMirror` for a value of type `Mirror`.
  var customMirror: Mirror

}
