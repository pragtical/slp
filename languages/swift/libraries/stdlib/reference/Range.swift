/// Operations declared on `Range` by the Swift standard library.
extension Range {

  /// Returns a Boolean value indicating whether the given element is contained within the range.
  func contains(_ element: Bound) -> Bool

  /// A Boolean value indicating whether the range contains no elements.
  var isEmpty: Bool

  /// Read the property `Range.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `Range.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Call `Range.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `Range.index` for a value of type `Index`.
  func index(before i: Index) -> Index

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Call `Range.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// The indices that are valid for subscripting the range, in ascending order.
  var indices: Indices

  /// Returns the range of indices described by this range expression within the given collection.
  func relative(to collection: C) -> Range<Bound>

  /// Returns a copy of this range clamped to the given limiting range.
  func clamped(to limits: Range) -> Range

  /// A textual representation of the range.
  var description: String

  /// A textual representation of the range, suitable for debugging.
  var debugDescription: String

  /// Read the property `Range.customMirror` for a value of type `Mirror`.
  var customMirror: Mirror

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// Call `Range.encode`.
  func encode(to encoder: Encoder) -> Void

  /// Returns a Boolean value indicating whether this range and the given range contain an element in common.
  func overlaps(_ other: Range<Bound>) -> Bool

  /// Returns a Boolean value indicating whether this range and the given closed range contain an element in common.
  func overlaps(_ other: ClosedRange<Bound>) -> Bool

  /// Returns a Boolean value indicating whether the given range is contained within this range.
  func contains(_ other: Range<Bound>) -> Bool

  /// Returns a Boolean value indicating whether the given closed range is contained within this range.
  func contains(_ other: ClosedRange<Bound>) -> Bool

}
