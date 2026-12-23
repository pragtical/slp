/// Operations declared on `StrideTo` by the Swift standard library.
extension StrideTo {

  /// Returns an iterator over the elements of this sequence.
  func makeIterator() -> StrideToIterator<Element>

  /// Read the property `StrideTo.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Read the property `StrideTo.customMirror` for a value of type `Mirror`.
  var customMirror: Mirror

  /// Read the property `StrideTo.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `StrideTo.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Read the property `StrideTo.count` for a value of type `Int`.
  var count: Int

  /// Call `StrideTo.index` for a value of type `Index`.
  func index(before i: Index) -> Index

  /// Call `StrideTo.index` for a value of type `Index`.
  func index(after i: Index) -> Index

}
