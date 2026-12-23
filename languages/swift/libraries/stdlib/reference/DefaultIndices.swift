/// Operations declared on `DefaultIndices` by the Swift standard library.
extension DefaultIndices {

  /// Read the property `DefaultIndices.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `DefaultIndices.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Call `DefaultIndices.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `DefaultIndices.formIndex`.
  func formIndex(after i: inout Index) -> Void

  /// Read the property `DefaultIndices.indices` for a value of type `Indices`.
  var indices: Indices

  /// Call `DefaultIndices.index` for a value of type `Index`.
  func index(_ i: Index, offsetBy distance: Int) -> Index

  /// Call `DefaultIndices.index` for a value of type `Index?`.
  func index(_ i: Index, offsetBy distance: Int, limitedBy limit: Index) -> Index?

  /// Call `DefaultIndices.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Call `DefaultIndices.index` for a value of type `Index`.
  func index(before i: Index) -> Index

  /// Call `DefaultIndices.formIndex`.
  func formIndex(before i: inout Index) -> Void

}
