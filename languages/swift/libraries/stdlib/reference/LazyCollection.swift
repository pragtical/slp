/// Operations declared on `LazyCollection` by the Swift standard library.
extension LazyCollection {

  /// The position of the first element in a non-empty collection.
  var startIndex: Index

  /// The collection's "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// Read the property `LazyCollection.indices` for a value of type `Indices`.
  var indices: Indices

  /// Call `LazyCollection.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// A Boolean value indicating whether the collection is empty.
  var isEmpty: Bool

  /// Returns the number of elements.
  var count: Int

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy n: Int, limitedBy limit: Index) -> Index?

  /// Call `LazyCollection.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Call `LazyCollection.index` for a value of type `Index`.
  func index(before i: Index) -> Index

}
