/// Operations declared on `Zip2Sequence` by the Swift standard library.
extension Zip2Sequence {

  /// Advances to the next element and returns it, or `nil` if no next element exists.
  func next() -> Element?

  /// Returns an iterator over the elements of this sequence.
  func makeIterator() -> Iterator

  /// Read the property `Zip2Sequence.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

}
