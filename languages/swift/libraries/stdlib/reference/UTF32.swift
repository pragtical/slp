/// Operations declared on `UTF32` by the Swift standard library.
extension UTF32 {

  /// Parses a single Unicode scalar value from `input`.
  func parseScalar(from input: inout I) -> Unicode.ParseResult<Encoding.EncodedScalar>

}
