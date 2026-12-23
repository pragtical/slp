/// Operations declared on `StrideThrough` by the Swift standard library.
extension StrideThrough {

  /// Returns an iterator over the elements of this sequence.
  func makeIterator() -> StrideThroughIterator<Element>

  /// Read the property `StrideThrough.underestimatedCount` for a value of type `Int`.
  var underestimatedCount: Int

  /// Read the property `StrideThrough.customMirror` for a value of type `Mirror`.
  var customMirror: Mirror

  /// Read the property `StrideThrough.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `StrideThrough.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Read the property `StrideThrough.count` for a value of type `Int`.
  var count: Int

  /// Call `StrideThrough.index` for a value of type `Index`.
  func index(before i: Index) -> Index

  /// Call `StrideThrough.index` for a value of type `Index`.
  func index(after i: Index) -> Index

}
