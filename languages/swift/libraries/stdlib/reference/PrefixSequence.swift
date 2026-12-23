/// Operations declared on `PrefixSequence` by the Swift standard library.
extension PrefixSequence {

  /// Call `PrefixSequence.next` for a value of type `Element?`.
  func next() -> Element?

  /// Call `PrefixSequence.makeIterator` for a value of type `Iterator`.
  func makeIterator() -> Iterator

  /// Call `PrefixSequence.prefix` for a value of type `PrefixSequence<Base>`.
  func prefix(_ maxLength: Int) -> PrefixSequence<Base>

}
