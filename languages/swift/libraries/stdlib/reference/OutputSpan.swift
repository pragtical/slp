/// Operations declared on `OutputSpan` by the Swift standard library.
extension OutputSpan {

  /// The number of initialized elements in this span.
  var count: Int

  /// The number of additional elements that can be added to this span.
  var freeCapacity: Int

  /// A Boolean value indicating whether the span is empty.
  var isEmpty: Bool

  /// A Boolean value indicating whether the span is full.
  var isFull: Bool

  /// The range of initialized indices for this `OutputSpan`.
  var indices: Range<Index>

  /// Exchange the elements at the two given indices.
  func swapAt(_ i: Index, _ j: Index) -> Void

  /// Exchange the elements at the two given indices.
  func swapAt(unchecked i: Index, unchecked j: Index) -> Void

  /// Append a single element to this span.
  func append(_ value: consuming Element) -> Void

  /// Remove the last initialized element from this span.
  func removeLast() -> Element

  /// Remove the last n elements of this span, returning the memory they occupy to the uninitialized state.
  func removeLast(_ n: Int) -> Void

  /// Remove all this span's elements and return its memory to the uninitialized state.
  func removeAll() -> Void

  /// Repeatedly append an element to this span.
  func append(repeating repeatedValue: Element, count: Int) -> Void

  /// Borrow the underlying initialized memory for read-only access.
  var span: Span<Element>

  /// Exclusively borrow the underlying initialized memory for mutation.
  var mutableSpan: MutableSpan<Element>

  /// Call the given closure with the unsafe buffer pointer addressed by this OutputSpan and a mutable reference to its count of initialized elements.
  func withUnsafeMutableBufferPointer(_ body: ( UnsafeMutableBufferPointer<Element>, _ initializedCount: inout Int ) throws(E) -> R) -> R

  /// Consume the output span and return the number of initialized elements.
  func finalize(for buffer: UnsafeMutableBufferPointer<Element>) -> Int

  /// Consume the output span and return the number of initialized elements.
  func finalize(for buffer: Slice<UnsafeMutableBufferPointer<Element>>) -> Int

  /// Read the property `OutputSpan.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `OutputSpan.makeBorrowingIterator` for a value of type `Span<Element>.BorrowingIterator`.
  func makeBorrowingIterator() -> Span<Element>.BorrowingIterator

}
