/// Operations declared on `InlineArray` by the Swift standard library.
extension InlineArray {

  /// The number of elements in the array.
  var count: Int

  /// A Boolean value indicating whether the array is empty.
  var isEmpty: Bool

  /// The position of the first element in a nonempty array.
  var startIndex: Index

  /// The array's "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// The indices that are valid for subscripting the array, in ascending order.
  var indices: Range<Index>

  /// Returns the position immediately after the given index.
  func index(after i: Index) -> Index

  /// Returns the position immediately before the given index.
  func index(before i: Index) -> Index

  /// Exchanges the values at the specified indices of the array.
  func swapAt(_ i: Index, _ j: Index) -> Void

  /// A span over the elements of this array.
  var span: Span<Element>

  /// A mutable span over the elements of this array.
  var mutableSpan: MutableSpan<Element>

  /// Read the property `InlineArray.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Call `InlineArray.makeBorrowingIterator` for a value of type `BorrowingIterator`.
  func makeBorrowingIterator() -> BorrowingIterator

  /// Call `InlineArray.hash`.
  func hash(into hasher: inout Hasher) -> Void

}
