/// Operations declared on `LazyPrefixWhileSequence` by the Swift standard library.
extension LazyPrefixWhileSequence {

  /// Call `LazyPrefixWhileSequence.next` for a value of type `Element?`.
  func next() -> Element?

  /// Call `LazyPrefixWhileSequence.makeIterator` for a value of type `Iterator`.
  func makeIterator() -> Iterator

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

}
