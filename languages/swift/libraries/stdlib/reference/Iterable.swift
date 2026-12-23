/// Operations declared on `Iterable` by the Swift standard library.
extension Iterable {

  /// Read the property `Iterable.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `Iterable.makeBorrowingIterator` for a value of type `Self`.
  func makeBorrowingIterator() -> Self

}
