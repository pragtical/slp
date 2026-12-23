/// Operations declared on `PartialRangeUpTo` by the Swift standard library.
extension PartialRangeUpTo {

  /// Call `PartialRangeUpTo.relative` for a value of type `Range<Bound>`.
  func relative(to collection: C) -> Range<Bound>

  /// Call `PartialRangeUpTo.contains` for a value of type `Bool`.
  func contains(_ element: Bound) -> Bool

  /// Call `PartialRangeUpTo.encode`.
  func encode(to encoder: Encoder) -> Void

}
