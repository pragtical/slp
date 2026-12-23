/// A collection of extended grapheme clusters. Move between valid positions with
/// `index(after:)`.
class String {
  /// Return the element count. For a string this counts extended grapheme clusters.
  var count: Int
  /// Check for an empty sequence before reading a required first or last element.
  var isEmpty: Bool
  /// Check for the supplied text at the corresponding boundary.
  func hasPrefix(_ prefix: String) -> Bool
  /// Check for the supplied text at the corresponding boundary.
  func hasSuffix(_ suffix: String) -> Bool
  /// Convert letters to lowercase. Non-letter characters are preserved.
  func lowercased() -> String
  /// Convert letters to uppercase. Non-letter characters are preserved.
  func uppercased() -> String

  /// Separate text into parts at matching delimiters.
  func split(separator: Character, maxSplits: Int = .max, omittingEmptySubsequences: Bool = true) -> [Substring]
  /// Append a value to the end of the sequence.
  func append(_ other: String) -> Void
  /// Read an endpoint as an optional. An empty collection returns `nil`.
  var first: Character?
  /// Read an endpoint as an optional. An empty collection returns `nil`.
  var last: Character?
}
