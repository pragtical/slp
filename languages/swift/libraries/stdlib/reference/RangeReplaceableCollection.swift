/// Operations declared on `RangeReplaceableCollection` by the Swift standard library.
extension RangeReplaceableCollection {

  /// Applies the given difference to this collection.
  func applying(_ difference: CollectionDifference<Element>) -> Self?

  /// Adds an element to the end of the collection.
  func append(_ newElement: Element) -> Void

  /// Adds the elements of a sequence or collection to the end of this collection.
  func append(contentsOf newElements: S) -> Void

  /// Inserts a new element into the collection at the specified position.
  func insert(_ newElement: Element, at i: Index) -> Void

  /// Inserts the elements of a sequence into the collection at the specified position.
  func insert(contentsOf newElements: C, at i: Index) -> Void

  /// Removes and returns the element at the specified position.
  func remove(at position: Index) -> Element

  /// Removes the elements in the specified subrange from the collection.
  func removeSubrange(_ bounds: Range<Index>) -> Void

  /// Removes the specified number of elements from the beginning of the collection.
  func removeFirst(_ k: Int) -> Void

  /// Removes and returns the first element of the collection.
  func removeFirst() -> Element

  /// Removes all elements from the collection.
  func removeAll(keepingCapacity keepCapacity: Bool = false) -> Void

  /// Prepares the collection to store the specified number of elements, when doing so is appropriate for the underlying type.
  func reserveCapacity(_ n: Int) -> Void

  /// Replaces the specified subrange of elements with the given collection.
  func replaceSubrange(_ subrange: R, with newElements: C) -> Void

  /// Call `RangeReplaceableCollection.replaceSubrange`.
  func replaceSubrange(_ subrange: Range<Index>, with newElements: C) -> Void

  /// Removes the elements in the specified subrange from the collection.
  func removeSubrange(_ bounds: R) -> Void

  /// Removes and returns the last element of the collection.
  func popLast() -> Element?

  /// Removes and returns the last element of the collection.
  func removeLast() -> Element

  /// Removes the specified number of elements from the end of the collection.
  func removeLast(_ k: Int) -> Void

  /// Returns a new collection of the same type containing, in order, the elements of the original collection that satisfy the given predicate.
  func filter(_ isIncluded: (Element) throws(E) -> Bool) -> Self

  /// Removes all the elements that satisfy the given predicate.
  func removeAll(where shouldBeRemoved: (Element) throws -> Bool) -> Void

  /// Removes the elements at the given indices.
  func removeSubranges(_ subranges: RangeSet<Index>) -> Void

}
