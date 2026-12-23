/// Operations declared on `UTF8Span` by the Swift standard library.
extension UTF8Span {

  /// A Boolean value that indicates whether the UTF-8 span is empty.
  var isEmpty: Bool

  /// A span used to access the code units.
  var span: Span<UInt8>

  /// Returns whether contents are known to be all-ASCII. A return value of `true` means that all code units are ASCII. A return value of `false` means there _may_ be non-ASCII content.
  var isKnownASCII: Bool

  /// Do a scan checking for whether the contents are all-ASCII.
  func checkForASCII() -> Bool

  /// Returns whether the contents are known to be NFC. This is not always checked at initialization time and is set by `checkForNFC`.
  var isKnownNFC: Bool

  /// Do a scan checking for whether the contents are in Normal Form C. When the contents are in NFC, canonical equivalence checks are much faster.
  func checkForNFC(quickCheck: Bool) -> Bool

  /// The number of UTF-8 code units in the span.
  var count: Int

  /// Whether this span has the same bytes as `other`.
  func bytesEqual(to other: some Sequence<UInt8>) -> Bool

  /// Whether this span has the same `Unicode.Scalar`s as `other`.
  func unicodeScalarsEqual(to other: some Sequence<Unicode.Scalar>) -> Bool

  /// Whether this span has the same `Character`s as `other`.
  func charactersEqual(to other: some Sequence<Character>) -> Bool

  /// Whether `self` is equivalent to `other` under Unicode Canonical Equivalence.
  func isCanonicallyEquivalent(to other: UTF8Span) -> Bool

  /// Whether `self` orders less than `other` under Unicode Canonical Equivalence using normalized code-unit order (in NFC).
  func isCanonicallyLessThan(_ other: UTF8Span) -> Bool

  /// Returns a Boolean value indicating whether two instances refer to the same memory region, and have the same flags (such as ``isKnownASCII``).
  func isTriviallyIdentical(to other: Self) -> Bool

  /// Returns an iterator that will decode the code units into `Unicode.Scalar`s.
  func makeUnicodeScalarIterator() -> UnicodeScalarIterator

  /// Returns an iterator that will construct `Character`s from the underlying UTF-8 content.
  func makeCharacterIterator() -> CharacterIterator

}
