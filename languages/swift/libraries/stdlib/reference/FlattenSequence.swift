/// Operations declared on `FlattenSequence` by the Swift standard library.
extension FlattenSequence {

  /// Advances to the next element and returns it, or `nil` if no next element exists.
  func next() -> Element?

  /// Returns an iterator over the elements of this sequence.
  func makeIterator() -> Iterator

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

}
