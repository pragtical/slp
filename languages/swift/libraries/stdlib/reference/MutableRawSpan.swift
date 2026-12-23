/// Operations declared on `MutableRawSpan` by the Swift standard library.
extension MutableRawSpan {

  /// The number of bytes in the span.
  var byteCount: Int

  /// A Boolean value indicating whether the span is empty.
  var isEmpty: Bool

  /// The valid byte offsets for accessing this span, in ascending order.
  var byteOffsets: Range<Int>

  /// Calls the given closure with a pointer to the underlying bytes of the viewed contiguous storage.
  func withUnsafeBytes(_ body: (_ buffer: UnsafeRawBufferPointer) throws(E) -> Result) -> Result

  /// Calls the given closure with a mutable pointer to the underlying bytes of the viewed contiguous storage.
  func withUnsafeMutableBytes(_ body: (UnsafeMutableRawBufferPointer) throws(E) -> Result) -> Result

  /// Borrow the underlying initialized memory for read-only access.
  var bytes: RawSpan

  /// Returns a new instance of the given type, constructed from the raw memory at the specified offset.
  func unsafeLoad(fromByteOffset offset: Int = 0, as type: T.Type) -> T

  /// Returns a new instance of the given type, constructed from the raw memory at the specified offset.
  func unsafeLoad(fromUncheckedByteOffset offset: Int, as type: T.Type) -> T

  /// Returns a new instance of the given type, constructed from the raw memory at the specified offset.
  func unsafeLoadUnaligned(fromByteOffset offset: Int = 0, as type: T.Type) -> T

  /// Returns a new instance of the given type, constructed from the raw memory at the specified offset.
  func unsafeLoadUnaligned(fromUncheckedByteOffset offset: Int, as type: T.Type) -> T

  /// Returns a value constructed from the raw memory at the specified offset.
  func load(fromByteOffset offset: Int, as type: T.Type) -> T

  /// Returns a value constructed from the raw memory at the specified offset.
  func load(fromByteOffset offset: Int, as type: T.Type, _ byteOrder: ByteOrder) -> T

  /// Stores the given value's bytes into the span's raw memory at the specified byte offset.
  func storeBytes(of value: T, toByteOffset offset: Int = 0, as type: T.Type) -> Void

  /// Stores the given value's bytes into the span's raw memory at the specified byte offset.
  func storeBytes(of value: T, toUncheckedByteOffset offset: Int, as type: T.Type) -> Void

  /// Stores the given value's bytes to the specified offset into the span's memory.
  func storeBytes(of value: T, toByteOffset offset: Int, as type: T.Type) -> Void

  /// Stores the given value's bytes to the specified offset into the span's memory.
  func storeBytes(of value: T, toByteOffset offset: Int, as type: T.Type, _ byteOrder: ByteOrder) -> Void

  /// Stores the given value's bytes repeatedly into this span's memory.
  func storeBytes(repeating repeatedValue: T, count: Int, as type: T.Type) -> Void

  /// Stores the given value's bytes repeatedly into this span's memory.
  func storeBytes(repeating repeatedValue: T, count: Int, as type: T.Type, _ byteOrder: ByteOrder) -> Void

  /// Overwrites every byte of this span with the given value.
  func updateAll(repeating repeatedByte: UInt8) -> Void

  /// Overwrites every byte within a range of offsets with the given value.
  func updateSubrange(_ subrange: Range<Int>, repeating repeatedByte: UInt8) -> Void

  /// Overwrites every byte within a range of offsets with the given value.
  func updateSubrange(_ subrange: some RangeExpression<Int>, repeating repeatedByte: UInt8) -> Void

  /// Overwrites every byte of this span with the given value.
  func updateSubrange(_ subrange: UnboundedRange, repeating repeatedByte: UInt8) -> Void

  /// Overwrites every byte of this span by copying the bytes of the source.
  func updateAll(copying source: RawSpan) -> Void

  /// Overwrites every byte within a range of offsets by copying the bytes of the source.
  func updateSubrange(_ subrange: Range<Int>, copying source: RawSpan) -> Void

  /// Overwrites every byte within a range of offsets by copying the bytes of the source.
  func updateSubrange(_ subrange: some RangeExpression<Int>, copying source: RawSpan) -> Void

  /// Overwrites every byte of this span by copying the bytes of the source.
  func updateSubrange(_ subrange: UnboundedRange, copying source: RawSpan) -> Void

  /// Overwrites every byte of this span by moving the bytes from the source.
  func updateAll(moving source: inout OutputRawSpan) -> Void

  /// Overwrites every byte within a range of offsets by moving the bytes from the source.
  func updateSubrange(_ subrange: Range<Int>, moving source: inout OutputRawSpan) -> Void

  /// Overwrites every byte within a range of offsets by moving the bytes from the source.
  func updateSubrange(_ subrange: some RangeExpression<Int>, moving source: inout OutputRawSpan) -> Void

  /// Overwrites every byte of this span by moving the bytes from the source.
  func updateSubrange(_ subrange: UnboundedRange, moving source: inout OutputRawSpan) -> Void

  /// Overwrites bytes of this span, starting at a byte offset, by copying every byte of the source.
  func updateElements(startingAt byteOffset: inout Int, copyingAll source: borrowing I) -> Void

  /// Overwrites bytes of this span, starting at a byte offset, by copying every byte of the source.
  func updateElements(startingAt byteOffset: Int, copyingAll source: borrowing I) -> Int

  /// Overwrites bytes of this span, starting at a byte offset, by copying bytes from an iterator.
  func updateElements(startingAt byteOffset: inout Int, copyingFrom source: inout I) -> Void

  /// Read the property `MutableRawSpan.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `MutableRawSpan.makeBorrowingIterator` for a value of type `Span<UInt8>.BorrowingIterator`.
  func makeBorrowingIterator() -> Span<UInt8>.BorrowingIterator

}
