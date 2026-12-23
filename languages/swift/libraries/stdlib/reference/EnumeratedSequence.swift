/// Operations declared on `EnumeratedSequence` by the Swift standard library.
extension EnumeratedSequence {

  /// Advances to the next element and returns it, or `nil` if no next element exists.
  func next() -> Element?

  /// Returns an iterator over the elements of this sequence.
  func makeIterator() -> Iterator

  /// Read the property `EnumeratedSequence.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `EnumeratedSequence.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Read the property `EnumeratedSequence.count` for a value of type `Int`.
  var count: Int

  /// Read the property `EnumeratedSequence.isEmpty` for a value of type `Bool`.
  var isEmpty: Bool

  /// Call `EnumeratedSequence.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Call `EnumeratedSequence.index` for a value of type `Index`.
  func index(after index: Index) -> Index

  /// Call `EnumeratedSequence.index` for a value of type `Index`.
  func index(_ i: Index, offsetBy distance: Int) -> Index

  /// Call `EnumeratedSequence.index` for a value of type `Index?`.
  func index(_ i: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index?

  /// Call `EnumeratedSequence.index` for a value of type `Index`.
  func index(before index: Index) -> Index

}
