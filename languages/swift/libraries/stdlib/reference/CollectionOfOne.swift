/// Operations declared on `CollectionOfOne` by the Swift standard library.
extension CollectionOfOne {

  /// Advances to the next element and returns it, or `nil` if no next element exists.
  func next() -> Element?

  /// The position of the first element.
  var startIndex: Index

  /// The "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// Returns the position immediately after the given index.
  func index(after i: Index) -> Index

  /// Returns the position immediately before the given index.
  func index(before i: Index) -> Index

  /// Returns an iterator over the elements of this collection.
  func makeIterator() -> Iterator

  /// The number of elements in the collection, which is always one.
  var count: Int

  /// Call `CollectionOfOne.withContiguousStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousStorageIfAvailable(_ body: (UnsafeBufferPointer<Element>) throws(E) -> R) -> R?

  /// A span over the single element of this collection.
  var span: Span<Element>

  /// A mutable span over the single element of this collection.
  var mutableSpan: MutableSpan<Element>

  /// A textual representation of the collection, suitable for debugging.
  var debugDescription: String

  /// Read the property `CollectionOfOne.customMirror` for a value of type `Mirror`.
  var customMirror: Mirror

  /// Call `CollectionOfOne.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `CollectionOfOne.hashValue` for a value of type `Int`.
  var hashValue: Int

}
