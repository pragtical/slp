/// Operations declared on `PartialRangeThrough` by the Swift standard library.
extension PartialRangeThrough {

  /// Call `PartialRangeThrough.relative` for a value of type `Range<Bound>`.
  func relative(to collection: C) -> Range<Bound>

  /// Call `PartialRangeThrough.contains` for a value of type `Bool`.
  func contains(_ element: Bound) -> Bool

  /// Call `PartialRangeThrough.encode`.
  func encode(to encoder: Encoder) -> Void

}
