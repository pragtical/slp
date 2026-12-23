/// Indexed collection of elements. Check the length before accessing the first or last
/// element.
class Array {
  /// Return the element count. For a string this counts extended grapheme clusters.
  var count: Int
  /// Check for an empty sequence before reading a required first or last element.
  var isEmpty: Bool
  /// Read an endpoint as an optional. An empty collection returns `nil`.
  var first: Element?
  /// Read an endpoint as an optional. An empty collection returns `nil`.
  var last: Element?
  /// Append a value to the end of the sequence.
  func append(_ newElement: Element) -> Void
  /// Remove and return the element at a valid index.
  func remove(at index: Int) -> Element

  /// Keep elements for which the predicate succeeds.
  func filter(_ isIncluded: (Element) throws -> Bool) -> [Element]
  /// Apply the supplied transformation to each element in order. Use a filter to exclude
  /// elements.
  func map(_ transform: (Element) throws -> T) -> [T]

  /// Test whether the specified value occurs in the receiver.
  func contains(_ element: Element) -> Bool
  /// Discard all elements while retaining the collection itself.
  func removeAll(keepingCapacity: Bool = false) -> Void
}
