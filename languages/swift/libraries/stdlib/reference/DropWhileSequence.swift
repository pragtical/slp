/// Operations declared on `DropWhileSequence` by the Swift standard library.
extension DropWhileSequence {

  /// Call `DropWhileSequence.next` for a value of type `Element?`.
  func next() -> Element?

  /// Call `DropWhileSequence.makeIterator` for a value of type `Iterator`.
  func makeIterator() -> Iterator

  /// Call `DropWhileSequence.drop` for a value of type `Bool) -> DropWhileSequence<Base>`.
  func drop(while predicate: (Element) throws -> Bool) -> DropWhileSequence<Base>

}
