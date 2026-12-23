/// Operations declared on `Character` by the Swift standard library.
extension Character {

  /// A UTF-8 encoding of `self`.
  var utf8: UTF8View

  /// A UTF-16 encoding of `self`.
  var utf16: UTF16View

  /// Read the property `Character.unicodeScalars` for a value of type `UnicodeScalarView`.
  var unicodeScalars: UnicodeScalarView

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// A Boolean value indicating whether this is an ASCII character.
  var isASCII: Bool

  /// The ASCII encoding value of this character, if it is an ASCII character.
  var asciiValue: UInt8?

  /// A Boolean value indicating whether this character represents whitespace, including newlines.
  var isWhitespace: Bool

  /// A Boolean value indicating whether this character represents a newline.
  var isNewline: Bool

  /// A Boolean value indicating whether this character represents a number.
  var isNumber: Bool

  /// A Boolean value indicating whether this character represents a whole number.
  var isWholeNumber: Bool

  /// The numeric value this character represents, if it represents a whole number.
  var wholeNumberValue: Int?

  /// A Boolean value indicating whether this character represents a hexadecimal digit.
  var isHexDigit: Bool

  /// The numeric value this character represents, if it is a hexadecimal digit.
  var hexDigitValue: Int?

  /// A Boolean value indicating whether this character is a letter.
  var isLetter: Bool

  /// Returns an uppercased version of this character.
  func uppercased() -> String

  /// Returns a lowercased version of this character.
  func lowercased() -> String

  /// A Boolean value indicating whether this character is considered uppercase.
  var isUppercase: Bool

  /// A Boolean value indicating whether this character is considered lowercase.
  var isLowercase: Bool

  /// A Boolean value indicating whether this character changes under any form of case conversion.
  var isCased: Bool

  /// A Boolean value indicating whether this character represents a symbol.
  var isSymbol: Bool

  /// A Boolean value indicating whether this character represents a symbol that naturally appears in mathematical contexts.
  var isMathSymbol: Bool

  /// A Boolean value indicating whether this character represents a currency symbol.
  var isCurrencySymbol: Bool

  /// A Boolean value indicating whether this character represents punctuation.
  var isPunctuation: Bool

  /// A mirror that reflects the `Character` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `Character` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

  /// Writes the character into the given output stream.
  func write(to target: inout Target) -> Void

}
