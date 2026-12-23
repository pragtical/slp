/// Operations declared on `String` by the Swift standard library.
extension String {

  /// Creates a new string by copying the null-terminated data referenced by the given pointer using the specified encoding.
  static func decodeCString(_ cString: UnsafePointer<Encoding.CodeUnit>?, as encoding: Encoding.Type, repairingInvalidCodeUnits isRepairing: Bool = true) -> (result: String, repairsMade: Bool)?

  /// Access the type member `String.decodeCString` for a value of type `(result: String, repairsMade: Bool)?`.
  static func decodeCString(_ cString: [Encoding.CodeUnit], as encoding: Encoding.Type, repairingInvalidCodeUnits isRepairing: Bool = true) -> (result: String, repairsMade: Bool)?

  /// Access the type member `String.decodeCString` for a value of type `(result: String, repairsMade: Bool)?`.
  static func decodeCString(_ cString: String, as encoding: Encoding.Type, repairingInvalidCodeUnits isRepairing: Bool = true) -> (result: String, repairsMade: Bool)?

  /// Access the type member `String.decodeCString` for a value of type `(result: String, repairsMade: Bool)?`.
  static func decodeCString(_ cString: inout Encoding.CodeUnit, as encoding: Encoding.Type, repairingInvalidCodeUnits isRepairing: Bool = true) -> (result: String, repairsMade: Bool)?

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// Read the property `String.codingKey` for a value of type `CodingKey`.
  var codingKey: CodingKey

  /// A view of the string's contents as a collection of characters.
  var characters: String

  /// Applies the given closure to a mutable view of the string's characters.
  func withMutableCharacters(_ body: (inout String) -> R) -> R

  /// Read the property `String.customPlaygroundQuickLook` for a value of type `_PlaygroundQuickLook`.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

  /// A mirror that reflects the `String` instance.
  var customMirror: Mirror

  /// Appends the given string to this string.
  func write(_ other: String) -> Void

  /// Writes the string into the given output stream.
  func write(to target: inout Target) -> Void

  /// Calls the given closure with a pointer to the contents of the string, represented as a null-terminated sequence of UTF-8 code units.
  func withCString(_ body: (UnsafePointer<Int8>) throws(E) -> Result) -> Result

  /// Calls the given closure with a pointer to the contents of the string, represented as a null-terminated sequence of code units.
  func withCString(encodedAs targetEncoding: TargetEncoding.Type, _ body: (UnsafePointer<TargetEncoding.CodeUnit>) throws(E) -> Result) -> Result

  /// A representation of the string that is suitable for debugging.
  var debugDescription: String

  /// Returns a lowercase version of the string.
  func lowercased() -> String

  /// Returns an uppercase version of the string.
  func uppercased() -> String

  /// The value of this string.
  var description: String

  /// Returns a boolean value indicating whether this string is identical to `other`.
  func isTriviallyIdentical(to other: Self) -> Bool

  /// The position of the first character in a nonempty string.
  var startIndex: Index

  /// A string's "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// The number of characters in a string.
  var count: Int

  /// Returns the position immediately after the given index.
  func index(after i: Index) -> Index

  /// Returns the position immediately before the given index.
  func index(before i: Index) -> Index

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy distance: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index?

  /// Returns the distance between two indices.
  func distance(from start: Index, to end: Index) -> Int

  /// Call `String.makeIterator` for a value of type `Iterator`.
  func makeIterator() -> Iterator

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// The UTF-16 code unit offset corresponding to this index.
  func utf16Offset(in s: S) -> Int

  /// Read the property `String.encodedOffset` for a value of type `Int`.
  var encodedOffset: Int

  /// Returns the position in the given UTF-8 view that corresponds exactly to this index.
  func samePosition(in utf8: String.UTF8View) -> String.UTF8View.Index?

  /// Returns the position in the given UTF-16 view that corresponds exactly to this index.
  func samePosition(in utf16: String.UTF16View) -> String.UTF16View.Index?

  /// A Boolean value indicating whether a string has no characters.
  var isEmpty: Bool

  /// Call `String.hasPrefix` for a value of type `Bool`.
  func hasPrefix(_ prefix: String) -> Bool

  /// Call `String.hasSuffix` for a value of type `Bool`.
  func hasSuffix(_ suffix: String) -> Bool

  /// Returns whether this string's storage contains validly-encoded UTF-8 contents in contiguous memory.
  var isContiguousUTF8: Bool

  /// If this string is not contiguous, make it so. If this mutates the string, it will invalidate any pre-existing indices.
  func makeContiguousUTF8() -> Void

  /// Runs `body` over the content of this string in contiguous memory. If this string is not contiguous, this will first make it contiguous, which will also speed up subsequent access. If this mutates the string, it will invalidate any pre-existing indices.
  func withUTF8(_ body: (UnsafeBufferPointer<UInt8>) throws(E) -> R) -> R

  /// Reserves enough space in the string's underlying storage to store the specified number of ASCII characters.
  func reserveCapacity(_ n: Int) -> Void

  /// Appends the given string to this string.
  func append(_ other: String) -> Void

  /// Appends the given character to the string.
  func append(_ c: Character) -> Void

  /// Call `String.append`.
  func append(contentsOf newElements: String) -> Void

  /// Call `String.append`.
  func append(contentsOf newElements: Substring) -> Void

  /// Appends the characters in the given sequence to the string.
  func append(contentsOf newElements: S) -> Void

  /// Replaces the text within the specified bounds with the given characters.
  func replaceSubrange(_ subrange: Range<Index>, with newElements: C) -> Void

  /// Inserts a new character at the specified position.
  func insert(_ newElement: Character, at i: Index) -> Void

  /// Inserts a collection of characters at the specified position.
  func insert(contentsOf newElements: S, at i: Index) -> Void

  /// Removes and returns the character at the specified position.
  func remove(at i: Index) -> Character

  /// Removes the characters in the given range.
  func removeSubrange(_ bounds: Range<Index>) -> Void

  /// Replaces this string with the empty string.
  func removeAll(keepingCapacity keepCapacity: Bool = false) -> Void

  /// Call `String.max` for a value of type `T`.
  func max(_ x: T, _ y: T) -> T

  /// Call `String.min` for a value of type `T`.
  func min(_ x: T, _ y: T) -> T

  /// Returns the index value immediately after the index you provide.
  func index(after idx: Index) -> Index

  /// Returns the index value immediately before the index you provide.
  func index(before idx: Index) -> Index

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy n: Int, limitedBy limit: Index) -> Index?

  /// A UTF-16 encoding of `self`.
  var utf16: UTF16View

  /// Returns the position in the given view of Unicode scalars that corresponds exactly to this index.
  func samePosition(in unicodeScalars: String.UnicodeScalarView) -> String.UnicodeScalarIndex?

  /// Returns the distance between two indices.
  func distance(from i: Index, to j: Index) -> Int

  /// A UTF-8 encoding of `self`.
  var utf8: UTF8View

  /// A contiguously stored null-terminated UTF-8 representation of the string.
  var utf8CString: ContiguousArray<CChar>

  /// Read the property `String.span` for a value of type `Span<UTF8.CodeUnit>`.
  var span: Span<UTF8.CodeUnit>

  /// Call `String.withContiguousStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousStorageIfAvailable(_ body: (UnsafeBufferPointer<Element>) throws -> R) -> R?

  /// The string's value represented as a collection of Unicode scalar values.
  var unicodeScalars: UnicodeScalarView

  /// Appends the given Unicode scalar to the view.
  func append(_ c: Unicode.Scalar) -> Void

  /// Returns the position in the given string that corresponds exactly to this index.
  func samePosition(in characters: String) -> String.Index?

  /// Read the property `String.utf8Span` for a value of type `UTF8Span`.
  var utf8Span: UTF8Span

}
