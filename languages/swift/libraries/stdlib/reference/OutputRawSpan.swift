/// Operations declared on `OutputRawSpan` by the Swift standard library.
extension OutputRawSpan {

  /// The number of initialized bytes in this span.
  var byteCount: Int

  /// The number of additional bytes that can be appended to this span.
  var freeCapacity: Int

  /// A Boolean value indicating whether the span is empty.
  var isEmpty: Bool

  /// A Boolean value indicating whether the span is full.
  var isFull: Bool

  /// The indices that are valid for subscripting the span, in ascending order.
  var byteOffsets: Range<Int>

  /// Append a single byte to this span.
  func append(_ value: UInt8) -> Void

  /// Remove the last byte from this span.
  func removeLast() -> UInt8

  /// Remove the last n bytes from this span, returning the memory they occupy to the uninitialized state.
  func removeLast(_ n: Int) -> Void

  /// Remove all this span's bytes and return its memory to the uninitialized state.
  func removeAll() -> Void

  /// Appends the given value's bytes to this span's bytes.
  func append(_ value: T, as type: T.Type) -> Void

  /// Appends the given value's bytes to this span's bytes.
  func append(_ value: T, as type: T.Type, _ byteOrder: ByteOrder) -> Void

  /// Appends the given value's bytes repeatedly to this span's bytes.
  func append(repeating repeatedValue: T, count: Int, as type: T.Type) -> Void

  /// Appends the given value's bytes repeatedly to this span's bytes.
  func append(repeating repeatedValue: T, count: Int, as type: T.Type, _ byteOrder: ByteOrder) -> Void

  /// Borrow the underlying initialized memory for read-only access.
  var bytes: RawSpan

  /// Exclusively borrow the underlying initialized memory for mutation.
  var mutableBytes: MutableRawSpan

  /// Call the given closure with the unsafe buffer pointer addressed by this OutputRawSpan and a mutable reference to its count of initialized bytes.
  func withUnsafeMutableBytes(_ body: ( UnsafeMutableRawBufferPointer, _ initializedCount: inout Int ) throws(E) -> R) -> R

  /// Consume the output span and return the number of initialized bytes.
  func finalize(for buffer: UnsafeMutableRawBufferPointer) -> Int

  /// Consume the output span and return the number of initialized bytes.
  func finalize(for buffer: Slice<UnsafeMutableRawBufferPointer>) -> Int

  /// Read the property `OutputRawSpan.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `OutputRawSpan.makeBorrowingIterator` for a value of type `Span<UInt8>.BorrowingIterator`.
  func makeBorrowingIterator() -> Span<UInt8>.BorrowingIterator

}
