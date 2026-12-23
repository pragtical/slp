/// Operations declared on `AnyBidirectionalCollection` by the Swift standard library.
extension AnyBidirectionalCollection {

  /// Returns an iterator over the elements of this collection.
  func makeIterator() -> Iterator

  /// Call `AnyBidirectionalCollection.dropLast` for a value of type `AnyBidirectionalCollection<Element>`.
  func dropLast(_ n: Int = 1) -> AnyBidirectionalCollection<Element>

  /// Call `AnyBidirectionalCollection.prefix` for a value of type `Bool) -> AnyBidirectionalCollection<Element>`.
  func prefix(while predicate: (Element) throws -> Bool) -> AnyBidirectionalCollection<Element>

  /// Call `AnyBidirectionalCollection.suffix` for a value of type `AnyBidirectionalCollection<Element>`.
  func suffix(_ maxLength: Int) -> AnyBidirectionalCollection<Element>

  /// Read the property `AnyBidirectionalCollection.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `AnyBidirectionalCollection.map` for a value of type `T) -> [T]`.
  func map(_ transform: (Element) throws(E) -> T) -> [T]

  /// Call `AnyBidirectionalCollection.filter` for a value of type `Bool) -> [Element]`.
  func filter(_ isIncluded: (Element) throws -> Bool) -> [Element]

  /// Call `AnyBidirectionalCollection.forEach` for a value of type `Void) -> Void`.
  func forEach(_ body: (Element) throws -> Void) -> Void

  /// Call `AnyBidirectionalCollection.drop` for a value of type `Bool) -> AnyBidirectionalCollection<Element>`.
  func drop(while predicate: (Element) throws -> Bool) -> AnyBidirectionalCollection<Element>

  /// Call `AnyBidirectionalCollection.dropFirst` for a value of type `AnyBidirectionalCollection<Element>`.
  func dropFirst(_ n: Int = 1) -> AnyBidirectionalCollection<Element>

  /// Call `AnyBidirectionalCollection.prefix` for a value of type `AnyBidirectionalCollection<Element>`.
  func prefix(_ maxLength: Int = 1) -> AnyBidirectionalCollection<Element>

  /// The position of the first element in a non-empty collection.
  var startIndex: Index

  /// The collection's "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// Call `AnyBidirectionalCollection.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `AnyBidirectionalCollection.formIndex`.
  func formIndex(after i: inout Index) -> Void

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy n: Int, limitedBy limit: Index) -> Index?

  /// Offsets the given index by the specified distance.
  func formIndex(_ i: inout Index, offsetBy n: Int) -> Void

  /// Offsets the given index by the specified distance, unless that distance is beyond a given limiting index.
  func formIndex(_ i: inout Index, offsetBy n: Int, limitedBy limit: Index) -> Bool

  /// Call `AnyBidirectionalCollection.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// The number of elements.
  var count: Int

  /// Call `AnyBidirectionalCollection.index` for a value of type `Index`.
  func index(before i: Index) -> Index

  /// Call `AnyBidirectionalCollection.formIndex`.
  func formIndex(before i: inout Index) -> Void

}
