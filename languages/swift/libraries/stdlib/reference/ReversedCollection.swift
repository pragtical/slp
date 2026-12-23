/// Operations declared on `ReversedCollection` by the Swift standard library.
extension ReversedCollection {

  /// Call `ReversedCollection.next` for a value of type `Element?`.
  func next() -> Element?

  /// Call `ReversedCollection.makeIterator` for a value of type `Iterator`.
  func makeIterator() -> Iterator

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `ReversedCollection.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `ReversedCollection.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Call `ReversedCollection.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `ReversedCollection.index` for a value of type `Index`.
  func index(before i: Index) -> Index

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy n: Int, limitedBy limit: Index) -> Index?

  /// Call `ReversedCollection.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Reversing a reversed collection returns the original collection.
  func reversed() -> Base

}
