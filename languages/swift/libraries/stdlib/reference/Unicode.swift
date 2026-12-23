/// Operations declared on `Unicode` by the Swift standard library.
extension Unicode {

  /// Access the type member `Unicode.encodedReplacementCharacter`.
  static var encodedReplacementCharacter: EncodedScalar

  /// Returns whether the given code unit represents an ASCII scalar
  static func isASCII(_ x: CodeUnit) -> Bool

  /// Access the type member `Unicode.decode` for a value of type `Unicode.Scalar`.
  static func decode(_ source: EncodedScalar) -> Unicode.Scalar

  /// Access the type member `Unicode.encode` for a value of type `EncodedScalar?`.
  static func encode(_ source: Unicode.Scalar) -> EncodedScalar?

  /// Access the type member `Unicode.transcode` for a value of type `EncodedScalar?`.
  static func transcode(_ content: FromEncoding.EncodedScalar, from _: FromEncoding.Type) -> EncodedScalar?

  /// Parses a single Unicode scalar value from `input`.
  func parseScalar(from input: inout I) -> Unicode.ParseResult<Encoding.EncodedScalar>

  /// A mirror that reflects the `Unicode.Scalar` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `Unicode.Scalar` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

  /// Writes the textual representation of the Unicode scalar into the given output stream.
  func write(to target: inout Target) -> Void

  /// Read the property `Unicode.description` for a value of type `String`.
  var description: String

  /// Feeds the next scalar to the state machine, reporting if there is a word boundary at the current position or a previously reported candidate.
  func hasBreak(before nextScalar: Unicode.Scalar) -> (setCandidate: Bool, breakAtCandidate: Bool, breakHere: Bool)

  /// Returns true if the previously reported word boundary candidate needs to be promoted to a full break if there are no more scalars in the input text.
  func hasCandidateBreakAtEnd() -> Bool

  /// Call `Unicode.hasGuaranteedBreak` for a value of type `(setCandidate: Bool, breakAtCandidate: Bool, breakHere: Bool)`.
  func hasGuaranteedBreak(after previousScalar: Unicode.Scalar) -> (setCandidate: Bool, breakAtCandidate: Bool, breakHere: Bool)

  /// Returns the number of code units required to encode the given Unicode scalar.
  static func width(_ x: Unicode.Scalar) -> Int

  /// Returns the high-surrogate code unit of the surrogate pair representing the specified Unicode scalar.
  static func leadSurrogate(_ x: Unicode.Scalar) -> UTF16.CodeUnit

  /// Returns the low-surrogate code unit of the surrogate pair representing the specified Unicode scalar.
  static func trailSurrogate(_ x: Unicode.Scalar) -> UTF16.CodeUnit

  /// Returns a Boolean value indicating whether the specified code unit is a high-surrogate code unit.
  static func isLeadSurrogate(_ x: CodeUnit) -> Bool

  /// Returns a Boolean value indicating whether the specified code unit is a low-surrogate code unit.
  static func isTrailSurrogate(_ x: CodeUnit) -> Bool

  /// Returns a Boolean value indicating whether the specified code unit is a high or low surrogate code unit.
  static func isSurrogate(_ x: CodeUnit) -> Bool

  /// Returns the number of UTF-16 code units required for the given code unit sequence when transcoded to UTF-16, and a Boolean value indicating whether the sequence was found to contain only ASCII characters.
  static func transcodedLength(of input: Input, decodedAs sourceEncoding: Encoding.Type, repairingIllFormedSequences: Bool) -> (count: Int, isASCII: Bool)?

  /// Starts or continues decoding a UTF-8 sequence.
  func decode(_ input: inout I) -> UnicodeDecodingResult

  /// Encodes a Unicode scalar as a series of code units by calling the given closure on each code unit.
  static func encode(_ input: Unicode.Scalar, into processCodeUnit: (CodeUnit) -> Void) -> Void

  /// Returns a Boolean value indicating whether the specified code unit is a UTF-8 continuation byte.
  static func isContinuation(_ byte: CodeUnit) -> Bool

  /// Call `Unicode.next` for a value of type `Unicode.Scalar?`.
  func next() -> Unicode.Scalar?

  /// Call `Unicode.makeIterator` for a value of type `Iterator`.
  func makeIterator() -> Iterator

  /// A numeric representation of the Unicode scalar.
  var value: UInt32

  /// Returns a string representation of the Unicode scalar.
  func escaped(asASCII forceASCII: Bool) -> String

  /// A Boolean value indicating whether the Unicode scalar is an ASCII character.
  var isASCII: Bool

  /// An escaped textual representation of the Unicode scalar, suitable for debugging.
  var debugDescription: String

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `Unicode.utf16` for a value of type `UTF16View`.
  var utf16: UTF16View

  /// The position of the first code unit.
  var startIndex: Int

  /// The "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Int

  /// Read the property `Unicode.utf8` for a value of type `UTF8View`.
  var utf8: UTF8View

  /// Properties of this scalar defined by the Unicode standard.
  var properties: Properties

  /// A Boolean value indicating whether the scalar is alphabetic.
  var isAlphabetic: Bool

  /// A Boolean value indicating whether the scalar is an ASCII character commonly used for the representation of hexadecimal numbers.
  var isASCIIHexDigit: Bool

  /// A Boolean value indicating whether the scalar is a format control character that has a specific function in the Unicode Bidirectional Algorithm.
  var isBidiControl: Bool

  /// A Boolean value indicating whether the scalar is mirrored in bidirectional text.
  var isBidiMirrored: Bool

  /// A Boolean value indicating whether the scalar is a punctuation symbol explicitly called out as a dash in the Unicode Standard or a compatibility equivalent.
  var isDash: Bool

  /// A Boolean value indicating whether the scalar is a default-ignorable code point.
  var isDefaultIgnorableCodePoint: Bool

  /// A Boolean value indicating whether the scalar is deprecated.
  var isDeprecated: Bool

  /// A Boolean value indicating whether the scalar is a diacritic.
  var isDiacritic: Bool

  /// A Boolean value indicating whether the scalar's principal function is to extend the value or shape of a preceding alphabetic scalar.
  var isExtender: Bool

  /// A Boolean value indicating whether the scalar is excluded from composition when performing Unicode normalization.
  var isFullCompositionExclusion: Bool

  /// A Boolean value indicating whether the scalar is a grapheme base.
  var isGraphemeBase: Bool

  /// A Boolean value indicating whether the scalar is a grapheme extender.
  var isGraphemeExtend: Bool

  /// A Boolean value indicating whether the scalar is one that is commonly used for the representation of hexadecimal numbers or a compatibility equivalent.
  var isHexDigit: Bool

  /// A Boolean value indicating whether the scalar is one which is recommended to be allowed to appear in a non-starting position in a programming language identifier.
  var isIDContinue: Bool

  /// A Boolean value indicating whether the scalar is one which is recommended to be allowed to appear in a starting position in a programming language identifier.
  var isIDStart: Bool

  /// A Boolean value indicating whether the scalar is considered to be a CJKV (Chinese, Japanese, Korean, and Vietnamese) or other siniform (Chinese writing-related) ideograph.
  var isIdeographic: Bool

  /// A Boolean value indicating whether the scalar is an ideographic description character that determines how the two ideographic characters or ideographic description sequences that follow it are to be combined to form a single character.
  var isIDSBinaryOperator: Bool

  /// A Boolean value indicating whether the scalar is an ideographic description character that determines how the three ideographic characters or ideographic description sequences that follow it are to be combined to form a single character.
  var isIDSTrinaryOperator: Bool

  /// A Boolean value indicating whether the scalar is a format control character that has a specific function in controlling cursive joining and ligation.
  var isJoinControl: Bool

  /// A Boolean value indicating whether the scalar requires special handling for operations involving ordering, such as sorting and searching.
  var isLogicalOrderException: Bool

  /// A Boolean value indicating whether the scalar's letterform is considered lowercase.
  var isLowercase: Bool

  /// A Boolean value indicating whether the scalar is one that naturally appears in mathematical contexts.
  var isMath: Bool

  /// A Boolean value indicating whether the scalar is permanently reserved for internal use.
  var isNoncharacterCodePoint: Bool

  /// A Boolean value indicating whether the scalar is one that is used in writing to surround quoted text.
  var isQuotationMark: Bool

  /// A Boolean value indicating whether the scalar is a radical component of CJK characters, Tangut characters, or Yi syllables.
  var isRadical: Bool

  /// A Boolean value indicating whether the scalar has a "soft dot" that disappears when a diacritic is placed over the scalar.
  var isSoftDotted: Bool

  /// A Boolean value indicating whether the scalar is a punctuation symbol that typically marks the end of a textual unit.
  var isTerminalPunctuation: Bool

  /// A Boolean value indicating whether the scalar is one of the unified CJK ideographs in the Unicode Standard.
  var isUnifiedIdeograph: Bool

  /// A Boolean value indicating whether the scalar's letterform is considered uppercase.
  var isUppercase: Bool

  /// A Boolean value indicating whether the scalar is a whitespace character.
  var isWhitespace: Bool

  /// A Boolean value indicating whether the scalar is one which is recommended to be allowed to appear in a non-starting position in a programming language identifier, with adjustments made for NFKC normalized form.
  var isXIDContinue: Bool

  /// A Boolean value indicating whether the scalar is one which is recommended to be allowed to appear in a starting position in a programming language identifier, with adjustments made for NFKC normalized form.
  var isXIDStart: Bool

  /// A Boolean value indicating whether the scalar is a punctuation mark that generally marks the end of a sentence.
  var isSentenceTerminal: Bool

  /// A Boolean value indicating whether the scalar is a variation selector.
  var isVariationSelector: Bool

  /// A Boolean value indicating whether the scalar is recommended to have syntactic usage in patterns represented in source code.
  var isPatternSyntax: Bool

  /// A Boolean value indicating whether the scalar is recommended to be treated as whitespace when parsing patterns represented in source code.
  var isPatternWhitespace: Bool

  /// A Boolean value indicating whether the scalar is considered to be either lowercase, uppercase, or titlecase.
  var isCased: Bool

  /// A Boolean value indicating whether the scalar is ignored for casing purposes.
  var isCaseIgnorable: Bool

  /// A Boolean value indicating whether the scalar's normalized form differs from the `lowercaseMapping` of each constituent scalar.
  var changesWhenLowercased: Bool

  /// A Boolean value indicating whether the scalar's normalized form differs from the `uppercaseMapping` of each constituent scalar.
  var changesWhenUppercased: Bool

  /// A Boolean value indicating whether the scalar's normalized form differs from the `titlecaseMapping` of each constituent scalar.
  var changesWhenTitlecased: Bool

  /// A Boolean value indicating whether the scalar's normalized form differs from the case-fold mapping of each constituent scalar.
  var changesWhenCaseFolded: Bool

  /// A Boolean value indicating whether the scalar may change when it undergoes case mapping.
  var changesWhenCaseMapped: Bool

  /// A Boolean value indicating whether the scalar is one that is not identical to its NFKC case-fold mapping.
  var changesWhenNFKCCaseFolded: Bool

  /// A Boolean value indicating whether the scalar has an emoji presentation, whether or not it is the default.
  var isEmoji: Bool

  /// A Boolean value indicating whether the scalar is one that should be rendered with an emoji presentation, rather than a text presentation, by default.
  var isEmojiPresentation: Bool

  /// A Boolean value indicating whether the scalar is one that can modify a base emoji that precedes it.
  var isEmojiModifier: Bool

  /// A Boolean value indicating whether the scalar is one whose appearance can be changed by an emoji modifier that follows it.
  var isEmojiModifierBase: Bool

  /// The lowercase mapping of the scalar.
  var lowercaseMapping: String

  /// The titlecase mapping of the scalar.
  var titlecaseMapping: String

  /// The uppercase mapping of the scalar.
  var uppercaseMapping: String

  /// The earliest version of the Unicode Standard in which the scalar was assigned.
  var age: Unicode.Version?

  /// The general category (most usual classification) of the scalar.
  var generalCategory: Unicode.GeneralCategory

  /// The published name of the scalar.
  var name: String?

  /// The normative formal alias of the scalar.
  var nameAlias: String?

  /// The canonical combining class of the scalar.
  var canonicalCombiningClass: Unicode.CanonicalCombiningClass

  /// The numeric type of the scalar.
  var numericType: Unicode.NumericType?

  /// The numeric value of the scalar.
  var numericValue: Double?

}
