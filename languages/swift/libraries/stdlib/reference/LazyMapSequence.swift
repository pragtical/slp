/// Operations declared on `LazyMapSequence` by the Swift standard library.
extension LazyMapSequence {

  /// Advances to the next element and returns it, or `nil` if no next element exists.
  func next() -> Element?

  /// Returns an iterator over the elements of this sequence.
  func makeIterator() -> Iterator

  /// A value less than or equal to the number of elements in the sequence, calculated nondestructively.
  var underestimatedCount: Int

  /// Call `LazyMapSequence.map` for a value of type `ElementOfResult) -> LazyMapSequence<Base, ElementOfResult>`.
  func map(_ transform: @escaping (Element) -> ElementOfResult) -> LazyMapSequence<Base, ElementOfResult>

}
