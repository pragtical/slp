/// Operations declared on `Sequence` by the Swift standard library.
extension Sequence {

  /// Read the property `Sequence.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `Sequence.makeBorrowingIterator` for a value of type `BorrowingIteratorAdapter<Iterator>`.
  func makeBorrowingIterator() -> BorrowingIteratorAdapter<Iterator>

  /// Returns the elements of the sequence, shuffled using the given generator as a source for randomness.
  func shuffled(using generator: inout T) -> [Element]

  /// Returns the elements of the sequence, shuffled.
  func shuffled() -> [Element]

  /// Returns the elements of this sequence of sequences, concatenated.
  func joined() -> FlattenSequence<Self>

  /// Returns the concatenated elements of this sequence of sequences, inserting the given separator between each element.
  func joined(separator: Separator) -> JoinedSequence<Self>

  /// A sequence containing the same elements as this sequence, but on which some operations, such as `map` and `filter`, are implemented lazily.
  var lazy: LazySequence<Self>

  /// Call `Sequence.flatMap` for a value of type `ElementOfResult?) -> [ElementOfResult]`.
  func flatMap(_ transform: (Element) throws -> ElementOfResult?) -> [ElementOfResult]

  /// Returns an iterator over the elements of this sequence.
  func makeIterator() -> Self

  /// Returns an array containing the results of mapping the given closure over the sequence's elements.
  func map(_ transform: (Element) throws(E) -> T) -> [T]

  /// Returns an array containing, in order, the elements of the sequence that satisfy the given predicate.
  func filter(_ isIncluded: (Element) throws(E) -> Bool) -> [Element]

  /// Calls the given closure on each element in the sequence in the same order as a `for`-`in` loop.
  func forEach(_ body: (Element) throws -> Void) -> Void

  /// Returns the first element of the sequence that satisfies the given predicate.
  func first(where predicate: (Element) throws -> Bool) -> Element?

  /// Returns the longest possible subsequences of the sequence, in order, around elements equal to the given element.
  func split(separator: Element, maxSplits: Int = Int.max, omittingEmptySubsequences: Bool = true) -> [ArraySlice<Element>]

  /// Returns the longest possible subsequences of the sequence, in order, that don't contain elements satisfying the given predicate. Elements that are used to split the sequence are not returned as part of any subsequence.
  func split(maxSplits: Int = Int.max, omittingEmptySubsequences: Bool = true, whereSeparator isSeparator: (Element) throws -> Bool) -> [ArraySlice<Element>]

  /// Returns a subsequence, up to the given maximum length, containing the final elements of the sequence.
  func suffix(_ maxLength: Int) -> [Element]

  /// Returns a sequence containing all but the given number of initial elements.
  func dropFirst(_ k: Int = 1) -> DropFirstSequence<Self>

  /// Returns a sequence containing all but the given number of final elements.
  func dropLast(_ k: Int = 1) -> [Element]

  /// Returns a sequence by skipping the initial, consecutive elements that satisfy the given predicate.
  func drop(while predicate: (Element) throws -> Bool) -> DropWhileSequence<Self>

  /// Returns a sequence, up to the specified maximum length, containing the initial elements of the sequence.
  func prefix(_ maxLength: Int) -> PrefixSequence<Self>

  /// Returns a sequence containing the initial, consecutive elements that satisfy the given predicate.
  func prefix(while predicate: (Element) throws -> Bool) -> [Element]

  /// Call `Sequence.withContiguousStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousStorageIfAvailable(_ body: (UnsafeBufferPointer<Element>) throws -> R) -> R?

  /// Returns a sequence of pairs (*n*, *x*), where *n* represents a consecutive integer starting at zero and *x* represents an element of the sequence.
  func enumerated() -> EnumeratedSequence<Self>

  /// Returns the minimum element in the sequence, using the given predicate as the comparison between elements.
  func min(by areInIncreasingOrder: (Element, Element) throws -> Bool) -> Element?

  /// Returns the maximum element in the sequence, using the given predicate as the comparison between elements.
  func max(by areInIncreasingOrder: (Element, Element) throws -> Bool) -> Element?

  /// Returns the minimum element in the sequence.
  func min() -> Element?

  /// Returns the maximum element in the sequence.
  func max() -> Element?

  /// Returns a Boolean value indicating whether the initial elements of the sequence are equivalent to the elements in another sequence, using the given predicate as the equivalence test.
  func starts(with possiblePrefix: PossiblePrefix, by areEquivalent: (Element, PossiblePrefix.Element) throws -> Bool) -> Bool

  /// Returns a Boolean value indicating whether the initial elements of the sequence are the same as the elements in another sequence.
  func starts(with possiblePrefix: PossiblePrefix) -> Bool

  /// Returns a Boolean value indicating whether this sequence and another sequence contain equivalent elements in the same order, using the given predicate as the equivalence test.
  func elementsEqual(_ other: OtherSequence, by areEquivalent: (Element, OtherSequence.Element) throws -> Bool) -> Bool

  /// Returns a Boolean value indicating whether this sequence and another sequence contain the same elements in the same order.
  func elementsEqual(_ other: OtherSequence) -> Bool

  /// Returns a Boolean value indicating whether the sequence precedes another sequence in a lexicographical (dictionary) ordering, using the given predicate to compare elements.
  func lexicographicallyPrecedes(_ other: OtherSequence, by areInIncreasingOrder: (Element, Element) throws -> Bool) -> Bool

  /// Returns a Boolean value indicating whether the sequence precedes another sequence in a lexicographical (dictionary) ordering, using the less-than operator (`<`) to compare elements.
  func lexicographicallyPrecedes(_ other: OtherSequence) -> Bool

  /// Returns a Boolean value indicating whether the sequence contains an element that satisfies the given predicate.
  func contains(where predicate: (Element) throws -> Bool) -> Bool

  /// Returns a Boolean value indicating whether every element of a sequence satisfies a given predicate.
  func allSatisfy(_ predicate: (Element) throws -> Bool) -> Bool

  /// Returns a Boolean value indicating whether the sequence contains the given element.
  func contains(_ element: Element) -> Bool

  /// Returns the number of elements in the sequence that satisfy the given predicate.
  func count(where predicate: (Element) throws(E) -> Bool) -> Int

  /// Returns the result of combining the elements of the sequence using the given closure.
  func reduce(_ initialResult: Result, _ nextPartialResult: (_ partialResult: Result, Element) throws -> Result) -> Result

  /// Returns the result of combining the elements of the sequence using the given closure.
  func reduce(into initialResult: Result, _ updateAccumulatingResult: (_ partialResult: inout Result, Element) throws -> ()) -> Result

  /// Returns an array containing the elements of this sequence in reverse order.
  func reversed() -> [Element]

  /// Returns an array containing the concatenated results of calling the given transformation with each element of this sequence.
  func flatMap(_ transform: (Element) throws -> SegmentOfResult) -> [SegmentOfResult.Element]

  /// Returns an array containing the non-`nil` results of calling the given transformation with each element of this sequence.
  func compactMap(_ transform: (Element) throws -> ElementOfResult?) -> [ElementOfResult]

  /// Returns the elements of the sequence, sorted.
  func sorted() -> [Element]

  /// Returns the elements of the sequence, sorted using the given predicate as the comparison between elements.
  func sorted(by areInIncreasingOrder: (Element, Element) throws -> Bool) -> [Element]

  /// Returns a new string by concatenating the elements of the sequence, adding the given separator between each element.
  func joined(separator: String = "") -> String

}
