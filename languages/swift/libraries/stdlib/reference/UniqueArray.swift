/// Operations declared on `UniqueArray` by the Swift standard library.
extension UniqueArray {

  /// Adds an element to the end of the array.
  func append(_ item: consuming Element) -> Void

  /// Append a given number of items to the end of this array by populating an output span.
  func append(addingCount newItemCount: Int, initializingWith initializer: (inout OutputSpan<Element>) throws(E) -> Void) -> Void

  /// Moves the elements of a buffer to the end of this array, leaving the buffer uninitialized.
  func append(moving items: UnsafeMutableBufferPointer<Element>) -> Void

  /// Moves the elements of a output span to the end of this array, leaving the span empty.
  func append(moving items: inout OutputSpan<Element>) -> Void

  /// Copies the elements of a buffer to the end of this array.
  func append(copying newElements: UnsafeBufferPointer<Element>) -> Void

  /// Copies the elements of a buffer to the end of this array.
  func append(copying newElements: UnsafeMutableBufferPointer<Element>) -> Void

  /// Copies the elements of a span to the end of this array.
  func append(copying newElements: Span<Element>) -> Void

  /// Copies the elements of a sequence to the end of this array.
  func append(copying newElements: some Sequence<Element>) -> Void

  /// A Boolean value indicating whether this array contains no elements.
  var isEmpty: Bool

  /// The number of elements in this array.
  var count: Int

  /// The position of the first element in a nonempty array. This is always zero.
  var startIndex: Int

  /// The array’s "past the end” position—that is, the position one greater than the last valid subscript argument. This is always equal to array's count.
  var endIndex: Int

  /// The range of indices that are valid for subscripting the array.
  var indices: Range<Int>

  /// Exchanges the values at the specified indices of the array.
  func swapAt(_ i: Int, _ j: Int) -> Void

  /// Returns the position immediately after the given index.
  func index(after index: Int) -> Int

  /// Returns the position immediately before the given index.
  func index(before index: Int) -> Int

  /// Replaces the given index with its successor.
  func formIndex(after index: inout Int) -> Void

  /// Replaces the given index with its predecessor.
  func formIndex(before index: inout Int) -> Void

  /// Returns an index that is the specified distance from the given index.
  func index(_ index: Int, offsetBy n: Int) -> Int

  /// Returns the distance between two indices.
  func distance(from start: Index, to end: Index) -> Int

  /// Offsets the given index by the specified distance, but no further than the given limiting index.
  func formIndex(_ index: inout Index, offsetBy n: inout Int, limitedBy limit: Index) -> Void

  /// Read the property `UniqueArray.description` for a value of type `String`.
  var description: String

  /// Read the property `UniqueArray.debugDescription` for a value of type `String`.
  var debugDescription: String

  /// Call `UniqueArray.isTriviallyIdentical` for a value of type `Bool`.
  func isTriviallyIdentical(to other: borrowing Self) -> Bool

  /// Call `UniqueArray.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Inserts a new element into the array at the specified position.
  func insert(_ item: consuming Element, at index: Int) -> Void

  /// Inserts a given number of new items into this array at the specified position, using a callback to directly initialize array storage by populating an output span.
  func insert(addingCount newItemCount: Int, at index: Int, initializingWith initializer: (inout OutputSpan<Element>) throws(E) -> Void) -> Void

  /// Moves the elements of a fully initialized buffer into this array, starting at the specified position, and leaving the buffer uninitialized.
  func insert(moving items: UnsafeMutableBufferPointer<Element>, at index: Int) -> Void

  /// Moves the elements of an output span into this array, starting at the specified position, and leaving the span empty.
  func insert(moving items: inout OutputSpan<Element>, at index: Int) -> Void

  /// Copies the elements of a fully initialized buffer pointer into this array at the specified position.
  func insert(copying newElements: UnsafeBufferPointer<Element>, at index: Int) -> Void

  /// Copies the elements of a fully initialized buffer pointer into this array at the specified position.
  func insert(copying newElements: UnsafeMutableBufferPointer<Element>, at index: Int) -> Void

  /// Copies the elements of a span into this array at the specified position.
  func insert(copying newElements: Span<Element>, at index: Int) -> Void

  /// Copies the elements of a collection into this array at the specified position.
  func insert(copying newElements: some Collection<Element>, at index: Int) -> Void

  /// Removes all elements from the array, preserving its allocated capacity.
  func removeAll() -> Void

  /// Removes and returns the last element of the array.
  func removeLast() -> Element

  /// Removes and discards the specified number of elements from the end of the array.
  func removeLast(_ k: Int) -> Void

  /// Removes and returns the element at the specified position.
  func remove(at index: Int) -> Element

  /// Removes the specified subrange of elements from the array.
  func removeSubrange(_ bounds: Range<Int>) -> Void

  /// Removes the specified subrange of elements from the array.
  func removeSubrange(_ bounds: some RangeExpression<Int>) -> Void

  /// Removes and returns the last element of the array, if there is one.
  func popLast() -> Element?

  /// Replaces the specified range of elements by a given count of new items, using a callback to directly initialize array storage by populating an output span.
  func replaceSubrange(_ subrange: Range<Int>, addingCount newItemCount: Int, initializingWith initializer: (inout OutputSpan<Element>) throws(E) -> Void) -> Void

  /// Replaces the specified range of elements by moving the elements of a fully initialized buffer into their place. On return, the buffer is left in an uninitialized state.
  func replaceSubrange(_ subrange: Range<Int>, moving newElements: UnsafeMutableBufferPointer<Element>,) -> Void

  /// Replaces the specified range of elements by moving the contents of an output span into their place. On return, the span is left empty.
  func replaceSubrange(_ subrange: Range<Int>, moving items: inout OutputSpan<Element>) -> Void

  /// Replaces the specified subrange of elements by copying the elements of the given buffer pointer, which must be fully initialized.
  func replaceSubrange(_ subrange: Range<Int>, copying newElements: UnsafeBufferPointer<Element>) -> Void

  /// Replaces the specified subrange of elements by copying the elements of the given buffer pointer, which must be fully initialized.
  func replaceSubrange(_ subrange: Range<Int>, copying newElements: UnsafeMutableBufferPointer<Element>) -> Void

  /// Replaces the specified subrange of elements by copying the elements of the given span.
  func replaceSubrange(_ subrange: Range<Int>, copying newElements: Span<Element>) -> Void

  /// Replaces the specified subrange of elements by copying the elements of the given collection.
  func replaceSubrange(_ subrange: Range<Int>, copying newElements: consuming some Collection<Element>) -> Void

  /// The maximum number of elements this array can hold without having to reallocate its storage.
  var capacity: Int

  /// The number of additional elements that can be added to this array without reallocating its storage.
  var freeCapacity: Int

  /// A span over the elements of this array, providing direct read-only access.
  var span: Span<Element>

  /// A mutable span over the elements of this array, providing direct mutating access.
  var mutableSpan: MutableSpan<Element>

  /// Arbitrarily edit the storage underlying this array by invoking a user-supplied closure with a mutable `OutputSpan` view over it. This method calls its function argument at most once, allowing it to arbitrarily modify the contents of the output span it is given. The argument is free to add, remove or reorder any items; however, it is not allowed to replace the span or change its capacity.
  func edit(_ body: (inout OutputSpan<Element>) throws(E) -> R) -> R

  /// Grow or shrink the capacity of a unique array instance without discarding its contents.
  func setCapacity(_ newCapacity: Int) -> Void

  /// Ensure that the array has capacity to store the specified number of elements, by growing its storage buffer if necessary.
  func reserveCapacity(_ n: Int) -> Void

  /// Copy the contents of this array into a newly allocated unique array instance with just enough capacity to hold all its elements.
  func clone() -> Self

  /// Copy the contents of this array into a newly allocated unique array instance with the specified capacity.
  func clone(capacity: Int) -> Self

  /// Read the property `UniqueArray.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `UniqueArray.makeBorrowingIterator` for a value of type `BorrowingIterator`.
  func makeBorrowingIterator() -> BorrowingIterator

}
