/// Operations declared on `PartialRangeFrom` by the Swift standard library.
extension PartialRangeFrom {

  /// Call `PartialRangeFrom.relative` for a value of type `Range<Bound>`.
  func relative(to collection: C) -> Range<Bound>

  /// Call `PartialRangeFrom.contains` for a value of type `Bool`.
  func contains(_ element: Bound) -> Bool

  /// Returns an iterator for this sequence.
  func makeIterator() -> Iterator

  /// Call `PartialRangeFrom.encode`.
  func encode(to encoder: Encoder) -> Void

}
