/// Operations declared on `LazySequenceProtocol` by the Swift standard library.
extension LazySequenceProtocol {

  /// Returns a lazy sequence that skips any initial elements that satisfy `predicate`.
  func drop(while predicate: @escaping (Elements.Element) -> Bool) -> LazyDropWhileSequence<Self.Elements>

  /// Returns the elements of `self` that satisfy `isIncluded`.
  func filter(_ isIncluded: @escaping (Elements.Element) -> Bool) -> LazyFilterSequence<Self.Elements>

  /// Returns the concatenated results of mapping the given transformation over this sequence.
  func flatMap(_ transform: @escaping (Elements.Element) -> SegmentOfResult) -> LazySequence< FlattenSequence<LazyMapSequence<Elements, SegmentOfResult>>>

  /// Returns the non-`nil` results of mapping the given transformation over this sequence.
  func compactMap(_ transform: @escaping (Elements.Element) -> ElementOfResult?) -> LazyMapSequence< LazyFilterSequence< LazyMapSequence<Elements, ElementOfResult?>>, ElementOfResult >

  /// Returns a lazy sequence that concatenates the elements of this sequence of sequences.
  func joined() -> LazySequence<FlattenSequence<Elements>>

  /// Identical to `self`.
  var elements: Self

  /// Read the property `LazySequenceProtocol.lazy` for a value of type `LazySequence<Elements>`.
  var lazy: LazySequence<Elements>

  /// Read the property `LazySequenceProtocol.lazy` for a value of type `Elements`.
  var lazy: Elements

  /// Returns a `LazyMapSequence` over this `Sequence`. The elements of the result are computed lazily, each time they are read, by calling `transform` function on a base element.
  func map(_ transform: @escaping (Element) -> U) -> LazyMapSequence<Elements, U>

  /// Returns the non-`nil` results of mapping the given transformation over this sequence.
  func flatMap(_ transform: @escaping (Elements.Element) -> ElementOfResult?) -> LazyMapSequence< LazyFilterSequence< LazyMapSequence<Elements, ElementOfResult?>>, ElementOfResult >

  /// Returns a lazy sequence of the initial consecutive elements that satisfy `predicate`.
  func prefix(while predicate: @escaping (Elements.Element) -> Bool) -> LazyPrefixWhileSequence<Self.Elements>

}
