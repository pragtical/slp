/// Operations declared on `EmptyCollection` by the Swift standard library.
extension EmptyCollection {

  /// Returns `nil`, indicating that there are no more elements.
  func next() -> Element?

  /// Returns an empty iterator.
  func makeIterator() -> Iterator

  /// Always zero, just like `endIndex`.
  var startIndex: Index

  /// Always zero, just like `startIndex`.
  var endIndex: Index

  /// Always traps.
  func index(after i: Index) -> Index

  /// Always traps.
  func index(before i: Index) -> Index

  /// The number of elements (always zero).
  var count: Int

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy n: Int, limitedBy limit: Index) -> Index?

  /// The distance between two indexes (always zero).
  func distance(from start: Index, to end: Index) -> Int

  /// Call `EmptyCollection.withContiguousStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousStorageIfAvailable(_ body: (UnsafeBufferPointer<Element>) throws(E) -> R) -> R?

  /// Call `EmptyCollection.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `EmptyCollection.hashValue` for a value of type `Int`.
  var hashValue: Int

}
