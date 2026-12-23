/// Operations declared on `MutableCollection` by the Swift standard library.
extension MutableCollection {

  /// Reorders the elements of the collection such that all the elements that match the given predicate are after all the elements that don't match.
  func partition(by belongsInSecondPartition: (Element) throws -> Bool) -> Index

  /// Shuffles the collection in place, using the given generator as a source for randomness.
  func shuffle(using generator: inout T) -> Void

  /// Shuffles the collection in place.
  func shuffle() -> Void

  /// Call `MutableCollection.withContiguousMutableStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousMutableStorageIfAvailable(_ body: (inout UnsafeMutableBufferPointer<Element>) throws -> R) -> R?

  /// Exchanges the values at the specified indices of the collection.
  func swapAt(_ i: Index, _ j: Index) -> Void

  /// Moves the elements in the given subranges to just before the element at the specified index.
  func moveSubranges(_ subranges: RangeSet<Index>, to insertionPoint: Index) -> Range<Index>

  /// Removes the elements at the given indices.
  func removeSubranges(_ subranges: RangeSet<Index>) -> Void

  /// Reverses the elements of the collection in place.
  func reverse() -> Void

  /// Sorts the collection in place.
  func sort() -> Void

  /// Sorts the collection in place, using the given predicate as the comparison between elements.
  func sort(by areInIncreasingOrder: (Element, Element) throws -> Bool) -> Void

}
