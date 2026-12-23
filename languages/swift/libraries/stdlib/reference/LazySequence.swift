/// Operations declared on `LazySequence` by the Swift standard library.
extension LazySequence {

  /// Call `LazySequence.makeIterator` for a value of type `Iterator`.
  func makeIterator() -> Iterator

  /// Read the property `LazySequence.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// The `Base` (presumably non-lazy) sequence from which `self` was created.
  var elements: Elements

}
