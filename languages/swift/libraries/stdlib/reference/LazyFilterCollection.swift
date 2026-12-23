/// Operations declared on `LazyFilterCollection` by the Swift standard library.
extension LazyFilterCollection {

  /// Read the property `LazyFilterCollection.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// The position of the first element in a non-empty collection.
  var startIndex: Index

  /// The collection's "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// Call `LazyFilterCollection.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `LazyFilterCollection.formIndex`.
  func formIndex(after i: inout Index) -> Void

  /// Call `LazyFilterCollection.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Offsets the given index by the specified distance.
  func formIndex(_ i: inout Index, offsetBy n: Int) -> Void

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy n: Int, limitedBy limit: Index) -> Index?

  /// Offsets the given index by the specified distance, unless that distance is beyond a given limiting index.
  func formIndex(_ i: inout Index, offsetBy n: Int, limitedBy limit: Index) -> Bool

  /// Call `LazyFilterCollection.index` for a value of type `Index`.
  func index(before i: Index) -> Index

  /// Call `LazyFilterCollection.formIndex`.
  func formIndex(before i: inout Index) -> Void

}
