/// Operations declared on `DropFirstSequence` by the Swift standard library.
extension DropFirstSequence {

  /// Call `DropFirstSequence.makeIterator` for a value of type `Iterator`.
  func makeIterator() -> Iterator

  /// Call `DropFirstSequence.dropFirst` for a value of type `DropFirstSequence<Base>`.
  func dropFirst(_ k: Int) -> DropFirstSequence<Base>

}
