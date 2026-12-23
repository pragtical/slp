/// Operations declared on `DiscontiguousSlice` by the Swift standard library.
extension DiscontiguousSlice {

  /// The collection that the indexed collection wraps.
  var base: Base

  /// Call `DiscontiguousSlice.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `DiscontiguousSlice.description` for a value of type `String`.
  var description: String

  /// Read the property `DiscontiguousSlice.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `DiscontiguousSlice.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Read the property `DiscontiguousSlice.count` for a value of type `Int`.
  var count: Int

  /// Read the property `DiscontiguousSlice.isEmpty` for a value of type `Bool`.
  var isEmpty: Bool

  /// Call `DiscontiguousSlice.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Call `DiscontiguousSlice.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `DiscontiguousSlice.index` for a value of type `Index`.
  func index(before i: Index) -> Index

}
