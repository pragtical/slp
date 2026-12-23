/// Operations declared on `MutableSpan` by the Swift standard library.
extension MutableSpan {

  /// Converts this exclusive span into a shared span of cells containing its elements.
  func mutableCells() -> Span<MutableCell<Element>>

  /// Borrow the underlying initialized memory for read-only access.
  var span: Span<Element>

  /// The number of elements in the span.
  var count: Int

  /// A Boolean value indicating whether the span is empty.
  var isEmpty: Bool

  /// The range of valid indices for subscripting the span.
  var indices: Range<Index>

  /// Construct a raw span over the memory represented by this span.
  var bytes: RawSpan

  /// Construct a mutable raw span over the memory represented by this span.
  var mutableBytes: MutableRawSpan

  /// Exchange the elements at the two given indices.
  func swapAt(_ i: Index, _ j: Index) -> Void

  /// Exchange the elements at the two given indices.
  func swapAt(unchecked i: Index, unchecked j: Index) -> Void

  /// Call `MutableSpan.withUnsafeBufferPointer` for a value of type `Result) -> Result`.
  func withUnsafeBufferPointer(_ body: (_ buffer: UnsafeBufferPointer<Element>) throws(E) -> Result) -> Result

  /// Call `MutableSpan.withUnsafeMutableBufferPointer` for a value of type `Result) -> Result`.
  func withUnsafeMutableBufferPointer(_ body: (UnsafeMutableBufferPointer<Element>) throws(E) -> Result) -> Result

  /// Call `MutableSpan.withUnsafeBytes` for a value of type `Result) -> Result`.
  func withUnsafeBytes(_ body: (_ buffer: UnsafeRawBufferPointer) throws(E) -> Result) -> Result

  /// Call `MutableSpan.withUnsafeMutableBytes` for a value of type `Result) -> Result`.
  func withUnsafeMutableBytes(_ body: (_ buffer: UnsafeMutableRawBufferPointer) throws(E) -> Result) -> Result

  /// Overwrites every element of this span with the given value.
  func update(repeating repeatedValue: consuming Element) -> Void

  /// Overwrites every element of this span with the given value.
  func updateAll(repeating repeatedValue: consuming Element) -> Void

  /// Overwrites every element within a range of indices with the given value.
  func updateSubrange(_ subrange: Range<Index>, repeating repeatedValue: consuming Element) -> Void

  /// Overwrites every element within a range of indices with the given value.
  func updateSubrange(_ subrange: some RangeExpression<Index>, repeating repeatedValue: consuming Element) -> Void

  /// Overwrites every element of this span with the given value.
  func updateSubrange(_ subrange: UnboundedRange, repeating repeatedValue: consuming Element) -> Void

  /// Overwrites every element of this span by copying the elements of the source.
  func updateAll(copying source: Span<Element>) -> Void

  /// Overwrites every element within a range of indices by copying the elements of the source.
  func updateSubrange(_ subrange: Range<Index>, copying source: Span<Element>) -> Void

  /// Overwrites every element within a range of indices by copying the elements of the source.
  func updateSubrange(_ subrange: some RangeExpression<Index>, copying source: Span<Element>) -> Void

  /// Overwrites every element of this span by copying the elements of the source.
  func updateSubrange(_ subrange: UnboundedRange, copying source: Span<Element>) -> Void

  /// Overwrites every element of this span by moving the elements from the source.
  func updateAll(moving source: inout OutputSpan<Element>) -> Void

  /// Overwrites every element within a range of indices by moving the elements from the source.
  func updateSubrange(_ subrange: Range<Index>, moving source: inout OutputSpan<Element>) -> Void

  /// Overwrites every element within a range of indices by moving the elements from the source.
  func updateSubrange(_ subrange: some RangeExpression<Index>, moving source: inout OutputSpan<Element>) -> Void

  /// Overwrites every element of this span by moving the elements from the source.
  func updateSubrange(_ subrange: UnboundedRange, moving source: inout OutputSpan<Element>) -> Void

  /// Overwrites elements of this span, starting at an index, by copying every element of the source.
  func updateElements(startingAt index: inout Index, copyingAll source: borrowing I) -> Void

  /// Overwrites elements of this span, starting at an index, by copying every element of the source.
  func updateElements(startingAt index: Index, copyingAll source: borrowing I) -> Index

  /// Overwrites elements of this span, starting at an index, by copying elements from an iterator.
  func updateElements(startingAt index: inout Index, copyingFrom source: inout I) -> Void

  /// Read the property `MutableSpan.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `MutableSpan.makeBorrowingIterator` for a value of type `Span<Element>.BorrowingIterator`.
  func makeBorrowingIterator() -> Span<Element>.BorrowingIterator

}
