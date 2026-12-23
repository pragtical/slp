/// Operations declared on `DecodingError` by the Swift standard library.
extension DecodingError {

  /// A textual representation of this decoding error, intended for debugging.
  var debugDescription: String

  /// Returns a new `.dataCorrupted` error using a constructed coding path and the given debug description.
  static func dataCorruptedError(forKey key: C.Key, in container: C, debugDescription: String) -> DecodingError

  /// Returns a new `.dataCorrupted` error using a constructed coding path and the given debug description.
  static func dataCorruptedError(in container: any UnkeyedDecodingContainer, debugDescription: String) -> DecodingError

  /// Returns a new `.dataCorrupted` error using a constructed coding path and the given debug description.
  static func dataCorruptedError(in container: any SingleValueDecodingContainer, debugDescription: String) -> DecodingError

}
