/// Operations declared on `Substring` by the Swift standard library.
extension Substring {

  /// A view of the string's contents as a collection of characters.
  var characters: Substring

  /// Applies the given closure to a mutable view of the string's characters.
  func withMutableCharacters(_ body: (inout Substring) -> R) -> R

  /// Read the property `Substring.customPlaygroundQuickLook` for a value of type `_PlaygroundQuickLook`.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

  /// Returns whether this string's storage contains validly-encoded UTF-8 contents in contiguous memory.
  var isContiguousUTF8: Bool

  /// If this string is not contiguous, make it so. If this mutates the substring, it will invalidate any pre-existing indices.
  func makeContiguousUTF8() -> Void

  /// Runs `body` over the content of this substring in contiguous memory. If this substring is not contiguous, this will first make it contiguous, which will also speed up subsequent access. If this mutates the substring, it will invalidate any pre-existing indices.
  func withUTF8(_ body: (UnsafeBufferPointer<UInt8>) throws(E) -> R) -> R

  /// Returns the underlying string from which this substring was derived.
  var base: String

  /// Read the property `Substring.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `Substring.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Call `Substring.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `Substring.index` for a value of type `Index`.
  func index(before i: Index) -> Index

  /// Call `Substring.index` for a value of type `Index`.
  func index(_ i: Index, offsetBy distance: Int) -> Index

  /// Call `Substring.index` for a value of type `Index?`.
  func index(_ i: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index?

  /// Call `Substring.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Call `Substring.replaceSubrange`.
  func replaceSubrange(_ subrange: Range<Index>, with newElements: C) -> Void

  /// Call `Substring.replaceSubrange`.
  func replaceSubrange(_ subrange: Range<Index>, with newElements: Substring) -> Void

  /// Calls the given closure with a pointer to the contents of the string, represented as a null-terminated sequence of UTF-8 code units.
  func withCString(_ body: (UnsafePointer<CChar>) throws(E) -> Result) -> Result

  /// Calls the given closure with a pointer to the contents of the string, represented as a null-terminated sequence of code units.
  func withCString(encodedAs targetEncoding: TargetEncoding.Type, _ body: (UnsafePointer<TargetEncoding.CodeUnit>) throws(E) -> Result) -> Result

  /// Read the property `Substring.description` for a value of type `String`.
  var description: String

  /// Read the property `Substring.debugDescription` for a value of type `String`.
  var debugDescription: String

  /// Read the property `Substring.indices` for a value of type `Indices`.
  var indices: Indices

  /// Call `Substring.formIndex`.
  func formIndex(after i: inout Index) -> Void

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy n: Int, limitedBy limit: Index) -> Index?

  /// Call `Substring.withContiguousStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousStorageIfAvailable(_ body: (UnsafeBufferPointer<Element>) throws -> R) -> R?

  /// Call `Substring.formIndex`.
  func formIndex(before i: inout Index) -> Void

  /// A span over the UTF-8 code units that make up this substring.
  var span: Span<UTF8.CodeUnit>

  /// Returns a boolean value indicating whether this UTF8 view is trivially identical to `other`.
  func isTriviallyIdentical(to other: Self) -> Bool

  /// Read the property `Substring.utf8` for a value of type `UTF8View`.
  var utf8: UTF8View

  /// Read the property `Substring.utf16` for a value of type `UTF16View`.
  var utf16: UTF16View

  /// Read the property `Substring.unicodeScalars` for a value of type `UnicodeScalarView`.
  var unicodeScalars: UnicodeScalarView

  /// Call `Substring.replaceSubrange`.
  func replaceSubrange(_ subrange: Range<Index>, with replacement: C) -> Void

  /// Appends the elements of a sequence to the end of the substring.
  func append(contentsOf elements: S) -> Void

  /// Call `Substring.lowercased` for a value of type `String`.
  func lowercased() -> String

  /// Call `Substring.uppercased` for a value of type `String`.
  func uppercased() -> String

  /// Call `Substring.filter` for a value of type `Bool) -> String`.
  func filter(_ isIncluded: (Element) throws(E) -> Bool) -> String

  /// Call `Substring.write`.
  func write(_ other: String) -> Void

  /// Call `Substring.write`.
  func write(to target: inout Target) -> Void

  /// A UTF-8 span over the code units that make up this substring.
  var utf8Span: UTF8Span

}
