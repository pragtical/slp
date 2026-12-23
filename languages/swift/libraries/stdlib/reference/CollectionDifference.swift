/// Operations declared on `CollectionDifference` by the Swift standard library.
extension CollectionDifference {

  /// Call `CollectionDifference.inverse` for a value of type `Self`.
  func inverse() -> Self

  /// Read the property `CollectionDifference.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `CollectionDifference.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Returns the position immediately after the given index.
  func index(after index: Index) -> Index

  /// Returns the position immediately before the given index.
  func index(before index: Index) -> Index

  /// Call `CollectionDifference.formIndex`.
  func formIndex(_ index: inout Index, offsetBy distance: Int) -> Void

  /// Call `CollectionDifference.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Call `CollectionDifference.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Returns a new collection difference with associations between individual elements that have been removed and inserted only once.
  func inferringMoves() -> CollectionDifference<ChangeElement>

  /// Call `CollectionDifference.encode`.
  func encode(to encoder: Encoder) -> Void

}
