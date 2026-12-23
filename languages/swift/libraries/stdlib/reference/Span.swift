/// Operations declared on `Span` by the Swift standard library.
extension Span {

  /// Views the elements of this span as constant cells.
  func cells() -> Span<Cell<Element>>

  /// The number of elements in the span.
  var count: Int

  /// A Boolean value indicating whether the span is empty.
  var isEmpty: Bool

  /// The indices that are valid for subscripting the span, in ascending order.
  var indices: Range<Index>

  /// Construct a raw span over the memory represented by this span.
  var bytes: RawSpan

  /// Constructs a new span over the elements within the supplied range of indices within this span.
  func extracting(_ bounds: Range<Index>) -> Self

  /// Constructs a new span over the elements within the supplied range of indices within this span.
  func extracting(unchecked bounds: Range<Index>) -> Self

  /// Constructs a new span over the elements within the supplied range of indices within this span.
  func extracting(_ bounds: some RangeExpression<Index>) -> Self

  /// Constructs a new span over the elements within the supplied range of indices within this span.
  func extracting(unchecked bounds: ClosedRange<Index>) -> Self

  /// Constructs a new span over all the elements of this span.
  func extracting(_: UnboundedRange) -> Self

  /// Calls a closure with a pointer to the viewed contiguous storage.
  func withUnsafeBufferPointer(_ body: (_ buffer: UnsafeBufferPointer<Element>) throws(E) -> Result) -> Result

  /// Calls the given closure with a pointer to the underlying bytes of the viewed contiguous storage.
  func withUnsafeBytes(_ body: (_ buffer: UnsafeRawBufferPointer) throws(E) -> Result) -> Result

  /// Returns a Boolean value indicating whether two instances refer to the same memory region.
  func isIdentical(to other: Self) -> Bool

  /// Returns a Boolean value indicating whether two instances refer to the same memory region.
  func isTriviallyIdentical(to other: Self) -> Bool

  /// Returns the indices within this span where the memory represented by other is located, or nil if other is not located within this span.
  func indices(of other: borrowing Self) -> Range<Index>?

  /// Returns a span containing the initial elements of this span, up to the specified maximum length.
  func extracting(first maxLength: Int) -> Self

  /// Returns a span over all but the specified number of trailing elements.
  func extracting(droppingLast k: Int) -> Self

  /// Returns a span containing the trailing elements of this span, up to the specified maximum length.
  func extracting(last maxLength: Int) -> Self

  /// Returns a span over all but the specified number of initial elements.
  func extracting(droppingFirst k: Int) -> Self

  /// Call `Span.prefix` for a value of type `Self`.
  func prefix(_ maxLength: Int) -> Self

  /// Call `Span.suffix` for a value of type `Self`.
  func suffix(_ maxLength: Int) -> Self

  /// Call `Span.dropFirst` for a value of type `Self`.
  func dropFirst(_ k: Int = 1) -> Self

  /// Call `Span.dropLast` for a value of type `Self`.
  func dropLast(_ k: Int = 1) -> Self

  /// Read the property `Span.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `Span.makeBorrowingIterator` for a value of type `BorrowingIterator`.
  func makeBorrowingIterator() -> BorrowingIterator

}
