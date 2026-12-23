/// Operations declared on `BidirectionalCollection` by the Swift standard library.
extension BidirectionalCollection {

  /// Call `BidirectionalCollection.formIndex`.
  func formIndex(before i: inout Index) -> Void

  /// Call `BidirectionalCollection.index` for a value of type `Index`.
  func index(_ i: Index, offsetBy distance: Int) -> Index

  /// Call `BidirectionalCollection.index` for a value of type `Index?`.
  func index(_ i: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index?

  /// Call `BidirectionalCollection.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Removes and returns the last element of the collection.
  func popLast() -> Element?

  /// Removes and returns the last element of the collection.
  func removeLast() -> Element

  /// Removes the given number of elements from the end of the collection.
  func removeLast(_ k: Int) -> Void

  /// Returns a subsequence containing all but the specified number of final elements.
  func dropLast(_ k: Int) -> SubSequence

  /// Returns a subsequence, up to the given maximum length, containing the final elements of the collection.
  func suffix(_ maxLength: Int) -> SubSequence

  /// The last element of the collection.
  var last: Element?

  /// Returns the last element of the sequence that satisfies the given predicate.
  func last(where predicate: (Element) throws -> Bool) -> Element?

  /// Returns the index of the last element in the collection that matches the given predicate.
  func lastIndex(where predicate: (Element) throws -> Bool) -> Index?

  /// Returns the last index where the specified value appears in the collection.
  func lastIndex(of element: Element) -> Index?

  /// Returns the difference needed to produce this collection's ordered elements from the given collection, using the given predicate as an equivalence test.
  func difference(from other: C, by areEquivalent: (C.Element, Element) -> Bool) -> CollectionDifference<Element>

  /// Returns the difference needed to produce this collection's ordered elements from the given collection.
  func difference(from other: C) -> CollectionDifference<Element>

  /// Returns a view presenting the elements of the collection in reverse order.
  func reversed() -> ReversedCollection<Self>

  /// Returns a new string by concatenating the elements of the sequence, adding the given separator between each element.
  func joined(separator: String = "") -> String

}
