/// Operations declared on `JoinedSequence` by the Swift standard library.
extension JoinedSequence {

  /// Advances to the next element and returns it, or `nil` if no next element exists.
  func next() -> Element?

  /// Return an iterator over the elements of this sequence.
  func makeIterator() -> Iterator

}
