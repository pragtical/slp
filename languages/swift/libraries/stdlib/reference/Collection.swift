/// Operations declared on `Collection` by the Swift standard library.
extension Collection {

  /// Read the property `Collection.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Replaces the given index with its successor.
  func formIndex(after i: inout Index) -> Void

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy distance: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index?

  /// Offsets the given index by the specified distance.
  func formIndex(_ i: inout Index, offsetBy distance: Int) -> Void

  /// Offsets the given index by the specified distance, or so that it equals the given limiting index.
  func formIndex(_ i: inout Index, offsetBy distance: Int, limitedBy limit: Index) -> Bool

  /// Returns the distance between two indices.
  func distance(from start: Index, to end: Index) -> Int

  /// Returns a random element of the collection, using the given generator as a source for randomness.
  func randomElement(using generator: inout T) -> Element?

  /// Returns a random element of the collection.
  func randomElement() -> Element?

  /// Returns an iterator over the elements of the collection.
  func makeIterator() -> IndexingIterator<Self>

  /// Removes and returns the first element of the collection.
  func popFirst() -> Element?

  /// A Boolean value indicating whether the collection is empty.
  var isEmpty: Bool

  /// The first element of the collection.
  var first: Element?

  /// The number of elements in the collection.
  var count: Int

  /// Returns an array containing the results of mapping the given closure over the sequence's elements.
  func map(_ transform: (Element) throws(E) -> T) -> [T]

  /// Returns a subsequence containing all but the given number of initial elements.
  func dropFirst(_ k: Int = 1) -> SubSequence

  /// Returns a subsequence containing all but the specified number of final elements.
  func dropLast(_ k: Int = 1) -> SubSequence

  /// Returns a subsequence by skipping elements while `predicate` returns `true` and returning the remaining elements.
  func drop(while predicate: (Element) throws -> Bool) -> SubSequence

  /// Returns a subsequence, up to the specified maximum length, containing the initial elements of the collection.
  func prefix(_ maxLength: Int) -> SubSequence

  /// Returns a subsequence containing the initial elements until `predicate` returns `false` and skipping the remaining elements.
  func prefix(while predicate: (Element) throws -> Bool) -> SubSequence

  /// Returns a subsequence, up to the given maximum length, containing the final elements of the collection.
  func suffix(_ maxLength: Int) -> SubSequence

  /// Returns a subsequence from the start of the collection up to, but not including, the specified position.
  func prefix(upTo end: Index) -> SubSequence

  /// Returns a subsequence from the specified position to the end of the collection.
  func suffix(from start: Index) -> SubSequence

  /// Returns a subsequence from the start of the collection through the specified position.
  func prefix(through position: Index) -> SubSequence

  /// Returns the longest possible subsequences of the collection, in order, that don't contain elements satisfying the given predicate.
  func split(maxSplits: Int = Int.max, omittingEmptySubsequences: Bool = true, whereSeparator isSeparator: (Element) throws -> Bool) -> [SubSequence]

  /// Returns the longest possible subsequences of the collection, in order, around elements equal to the given element.
  func split(separator: Element, maxSplits: Int = Int.max, omittingEmptySubsequences: Bool = true) -> [SubSequence]

  /// Removes and returns the first element of the collection.
  func removeFirst() -> Element

  /// Removes the specified number of elements from the beginning of the collection.
  func removeFirst(_ k: Int) -> Void

  /// Returns the first index where the specified value appears in the collection.
  func firstIndex(of element: Element) -> Index?

  /// Returns the first index in which an element of the collection satisfies the given predicate.
  func firstIndex(where predicate: (Element) throws -> Bool) -> Index?

  /// Returns the indices of all the elements that match the given predicate.
  func indices(where predicate: (Element) throws -> Bool) -> RangeSet<Index>

  /// Returns the indices of all the elements that are equal to the given element.
  func indices(of element: Element) -> RangeSet<Index>

  /// Returns a collection of the elements in this collection that are not represented by the given range set.
  func removingSubranges(_ subranges: RangeSet<Index>) -> DiscontiguousSlice<Self>

  /// The indices that are valid for subscripting the collection, in ascending order.
  var indices: DefaultIndices<Self>

  /// Call `Collection.index` for a value of type `Index`.
  func index(_ i: Index, offsetBy n: T) -> Index

  /// Call `Collection.formIndex`.
  func formIndex(_ i: inout Index, offsetBy n: T) -> Void

  /// Call `Collection.index` for a value of type `Index?`.
  func index(_ i: Index, offsetBy n: T, limitedBy limit: Index) -> Index?

  /// Call `Collection.formIndex` for a value of type `Bool`.
  func formIndex(_ i: inout Index, offsetBy n: T, limitedBy limit: Index) -> Bool

  /// Call `Collection.distance` for a value of type `T`.
  func distance(from start: Index, to end: Index) -> T

  /// Call `Collection.flatMap` for a value of type `String?) -> [String]`.
  func flatMap(_ transform: (Element) throws -> String?) -> [String]

  /// Returns the first index in which an element of the collection satisfies the given predicate.
  func index(where _predicate: (Element) throws -> Bool) -> Index?

  /// Returns the first index where the specified value appears in the collection.
  func index(of element: Element) -> Index?

}
