/// Operations declared on `BorrowingIteratorProtocol` by the Swift standard library.
extension BorrowingIteratorProtocol {

  /// Returns a span over the next group of elements that are ready to by visited, up to the specifed maximum.
  func nextSpan() -> Span<Element>

  /// Call `BorrowingIteratorProtocol.skip` for a value of type `Int`.
  func skip(by offset: Int) -> Int

  /// Advances the position of this iterator by the specified offset, or until the end of the underlying type's elements.
  func skip(by offset: inout Int) -> Int

}
