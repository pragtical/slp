/// Operations declared on `RawSpan` by the Swift standard library.
extension RawSpan {

  /// The number of bytes in the span.
  var byteCount: Int

  /// A Boolean value indicating whether the span is empty.
  var isEmpty: Bool

  /// The indices that are valid for subscripting the span, in ascending order.
  var byteOffsets: Range<Int>

  /// Constructs a new span over the bytes within the supplied range of positions within this span.
  func extracting(_ bounds: Range<Int>) -> Self

  /// Constructs a new span over the bytes within the supplied range of positions within this span.
  func extracting(unchecked bounds: Range<Int>) -> Self

  /// Constructs a new span over the bytes within the supplied range of positions within this span.
  func extracting(_ bounds: some RangeExpression<Int>) -> Self

  /// Constructs a new span over the bytes within the supplied range of positions within this span.
  func extracting(unchecked bounds: ClosedRange<Int>) -> Self

  /// Constructs a new span over all the bytes of this span.
  func extracting(_: UnboundedRange) -> Self

  /// Calls the given closure with a pointer to the underlying bytes of the viewed contiguous storage.
  func withUnsafeBytes(_ body: (_ buffer: UnsafeRawBufferPointer) throws(E) -> Result) -> Result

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

  /// Returns a Boolean value indicating whether two instances refer to the same memory region.
  func isIdentical(to other: Self) -> Bool

  /// Returns a Boolean value indicating whether two instances refer to the same memory region.
  func isTriviallyIdentical(to other: Self) -> Bool

  /// Returns the byte offsets within this span where the memory represented by other is located, or nil if other is not located within this span.
  func byteOffsets(of other: borrowing Self) -> Range<Int>?

  /// Returns a span containing the initial bytes of this span, up to the specified maximum length.
  func extracting(first maxLength: Int) -> Self

  /// Returns a span over all but the specified number of trailing bytes.
  func extracting(droppingLast k: Int) -> Self

  /// Returns a span containing the trailing bytes of this span, up to the specified maximum length.
  func extracting(last maxLength: Int) -> Self

  /// Returns a span over all but the specified number of initial bytes.
  func extracting(droppingFirst k: Int) -> Self

  /// Call `RawSpan.prefix` for a value of type `Self`.
  func prefix(_ maxLength: Int) -> Self

  /// Call `RawSpan.suffix` for a value of type `Self`.
  func suffix(_ maxLength: Int) -> Self

  /// Call `RawSpan.dropFirst` for a value of type `Self`.
  func dropFirst(_ k: Int = 1) -> Self

  /// Call `RawSpan.dropLast` for a value of type `Self`.
  func dropLast(_ k: Int = 1) -> Self

  /// Read the property `RawSpan.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `RawSpan.makeBorrowingIterator` for a value of type `Span<UInt8>.BorrowingIterator`.
  func makeBorrowingIterator() -> Span<UInt8>.BorrowingIterator

}
