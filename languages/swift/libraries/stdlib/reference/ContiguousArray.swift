/// Operations declared on `ContiguousArray` by the Swift standard library.
extension ContiguousArray {

  /// Encodes the elements of this contiguous array into the given encoder in an unkeyed container.
  func encode(to encoder: any Encoder) -> Void

  /// The total number of elements that the array can contain without allocating new storage.
  var capacity: Int

  /// The position of the first element in a nonempty array.
  var startIndex: Int

  /// The array's "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Int

  /// Returns the position immediately after the given index.
  func index(after i: Int) -> Int

  /// Replaces the given index with its successor.
  func formIndex(after i: inout Int) -> Void

  /// Returns the position immediately before the given index.
  func index(before i: Int) -> Int

  /// Replaces the given index with its predecessor.
  func formIndex(before i: inout Int) -> Void

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Int, offsetBy distance: Int) -> Int

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Int, offsetBy distance: Int, limitedBy limit: Int) -> Int?

  /// Returns the distance between two indices.
  func distance(from start: Int, to end: Int) -> Int

  /// Exchanges the values at the specified indices of the array.
  func swapAt(_ i: Index, _ j: Index) -> Void

  /// The number of elements in the array.
  var count: Int

  /// Reserves enough space to store the specified number of elements.
  func reserveCapacity(_ minimumCapacity: Int) -> Void

  /// Adds a new element at the end of the array.
  func append(_ newElement: Element) -> Void

  /// Adds the elements of a sequence to the end of the array.
  func append(contentsOf newElements: S) -> Void

  /// Removes and returns the element at the specified position.
  func remove(at index: Int) -> Element

  /// Inserts a new element at the specified position.
  func insert(_ newElement: Element, at i: Int) -> Void

  /// Removes all elements from the array.
  func removeAll(keepingCapacity keepCapacity: Bool = false) -> Void

  /// Call `ContiguousArray.withContiguousMutableStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousMutableStorageIfAvailable(_ body: (inout UnsafeMutableBufferPointer<Element>) throws -> R) -> R?

  /// Call `ContiguousArray.withContiguousStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousStorageIfAvailable(_ body: (UnsafeBufferPointer<Element>) throws -> R) -> R?

  /// A mirror that reflects the array.
  var customMirror: Mirror

  /// A textual representation of the array and its elements.
  var description: String

  /// A textual representation of the array and its elements, suitable for debugging.
  var debugDescription: String

  /// Grows the array to have enough capacity for the specified number of elements, then calls the closure with an output span covering the array's uninitialized memory.
  func append(addingCapacity uninitializedCount: Int, initializingWith initializer: ( _ span: inout OutputSpan<Element> ) throws(E) -> Void) -> Void

  /// Calls a closure with a pointer to the array's contiguous storage.
  func withUnsafeBufferPointer(_ body: (UnsafeBufferPointer<Element>) throws(E) -> R) -> R

  /// A span over the elements of this array.
  var span: Span<Element>

  /// Call `ContiguousArray.withUnsafeMutableBufferPointer` for a value of type `R) -> R`.
  func withUnsafeMutableBufferPointer(_ body: (inout UnsafeMutableBufferPointer<Element>) throws(E) -> R) -> R

  /// A mutable span over the elements of this array.
  var mutableSpan: MutableSpan<Element>

  /// Replaces a range of elements with the elements in the specified collection.
  func replaceSubrange(_ subrange: Range<Int>, with newElements: C) -> Void

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// Calls the given closure with a pointer to the underlying bytes of the array's mutable contiguous storage.
  func withUnsafeMutableBytes(_ body: (UnsafeMutableRawBufferPointer) throws -> R) -> R

  /// Calls the given closure with a pointer to the underlying bytes of the array's contiguous storage.
  func withUnsafeBytes(_ body: (UnsafeRawBufferPointer) throws -> R) -> R

  /// Returns a boolean value indicating whether this array is identical to `other`.
  func isTriviallyIdentical(to other: Self) -> Bool

}
