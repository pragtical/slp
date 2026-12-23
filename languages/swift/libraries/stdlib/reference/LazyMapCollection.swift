/// Operations declared on `LazyMapCollection` by the Swift standard library.
extension LazyMapCollection {

  /// Read the property `LazyMapCollection.startIndex` for a value of type `Base.Index`.
  var startIndex: Base.Index

  /// Read the property `LazyMapCollection.endIndex` for a value of type `Base.Index`.
  var endIndex: Base.Index

  /// Call `LazyMapCollection.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `LazyMapCollection.formIndex`.
  func formIndex(after i: inout Index) -> Void

  /// Read the property `LazyMapCollection.indices` for a value of type `Indices`.
  var indices: Indices

  /// A Boolean value indicating whether the collection is empty.
  var isEmpty: Bool

  /// The number of elements in the collection.
  var count: Int

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy n: Int, limitedBy limit: Index) -> Index?

  /// Call `LazyMapCollection.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// A value less than or equal to the number of elements in the collection.
  func index(before i: Index) -> Index

  /// Call `LazyMapCollection.formIndex`.
  func formIndex(before i: inout Index) -> Void

  /// Call `LazyMapCollection.map` for a value of type `ElementOfResult) -> LazyMapCollection<Base, ElementOfResult>`.
  func map(_ transform: @escaping (Element) -> ElementOfResult) -> LazyMapCollection<Base, ElementOfResult>

}
