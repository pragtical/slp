/// Operations declared on `LazyFilterSequence` by the Swift standard library.
extension LazyFilterSequence {

  /// Advances to the next element and returns it, or `nil` if no next element exists.
  func next() -> Element?

  /// Returns an iterator over the elements of this sequence.
  func makeIterator() -> Iterator

  /// Call `LazyFilterSequence.filter` for a value of type `Bool) -> LazyFilterSequence<Base>`.
  func filter(_ isIncluded: @escaping (Element) -> Bool) -> LazyFilterSequence<Base>

}
