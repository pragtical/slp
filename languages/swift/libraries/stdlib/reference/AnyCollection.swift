/// Operations declared on `AnyCollection` by the Swift standard library.
extension AnyCollection {

  /// Returns an iterator over the elements of this collection.
  func makeIterator() -> Iterator

  /// Call `AnyCollection.dropLast` for a value of type `AnyCollection<Element>`.
  func dropLast(_ n: Int = 1) -> AnyCollection<Element>

  /// Call `AnyCollection.prefix` for a value of type `Bool) -> AnyCollection<Element>`.
  func prefix(while predicate: (Element) throws -> Bool) -> AnyCollection<Element>

  /// Call `AnyCollection.suffix` for a value of type `AnyCollection<Element>`.
  func suffix(_ maxLength: Int) -> AnyCollection<Element>

  /// Read the property `AnyCollection.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `AnyCollection.map` for a value of type `T) -> [T]`.
  func map(_ transform: (Element) throws(E) -> T) -> [T]

  /// Call `AnyCollection.filter` for a value of type `Bool) -> [Element]`.
  func filter(_ isIncluded: (Element) throws -> Bool) -> [Element]

  /// Call `AnyCollection.forEach` for a value of type `Void) -> Void`.
  func forEach(_ body: (Element) throws -> Void) -> Void

  /// Call `AnyCollection.drop` for a value of type `Bool) -> AnyCollection<Element>`.
  func drop(while predicate: (Element) throws -> Bool) -> AnyCollection<Element>

  /// Call `AnyCollection.dropFirst` for a value of type `AnyCollection<Element>`.
  func dropFirst(_ n: Int = 1) -> AnyCollection<Element>

  /// Call `AnyCollection.prefix` for a value of type `AnyCollection<Element>`.
  func prefix(_ maxLength: Int = 1) -> AnyCollection<Element>

  /// The position of the first element in a non-empty collection.
  var startIndex: Index

  /// The collection's "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// Call `AnyCollection.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `AnyCollection.formIndex`.
  func formIndex(after i: inout Index) -> Void

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy n: Int, limitedBy limit: Index) -> Index?

  /// Offsets the given index by the specified distance.
  func formIndex(_ i: inout Index, offsetBy n: Int) -> Void

  /// Offsets the given index by the specified distance, unless that distance is beyond a given limiting index.
  func formIndex(_ i: inout Index, offsetBy n: Int, limitedBy limit: Index) -> Bool

  /// Call `AnyCollection.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// The number of elements.
  var count: Int

}
