/// Operations declared on `ClosedRange` by the Swift standard library.
extension ClosedRange {

  /// A Boolean value indicating whether the range contains no elements.
  var isEmpty: Bool

  /// Call `ClosedRange.relative` for a value of type `Range<Bound>`.
  func relative(to collection: C) -> Range<Bound>

  /// Returns a Boolean value indicating whether the given element is contained within the range.
  func contains(_ element: Bound) -> Bool

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// The position of the first element in the range.
  var startIndex: Index

  /// The range's "past the end" position---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// Call `ClosedRange.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `ClosedRange.index` for a value of type `Index`.
  func index(before i: Index) -> Index

  /// Call `ClosedRange.index` for a value of type `Index`.
  func index(_ i: Index, offsetBy distance: Int) -> Index

  /// Call `ClosedRange.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Returns a Boolean value indicating whether the given range is contained within this closed range.
  func contains(_ other: Range<Bound>) -> Bool

  /// Returns a Boolean value indicating whether the given closed range is contained within this closed range.
  func contains(_ other: ClosedRange<Bound>) -> Bool

  /// A textual representation of the range.
  var description: String

  /// A textual representation of the range, suitable for debugging.
  var debugDescription: String

  /// Read the property `ClosedRange.customMirror` for a value of type `Mirror`.
  var customMirror: Mirror

  /// Returns a copy of this range clamped to the given limiting range.
  func clamped(to limits: ClosedRange) -> ClosedRange

  /// Returns a Boolean value indicating whether this range and the given closed range contain an element in common.
  func overlaps(_ other: ClosedRange<Bound>) -> Bool

  /// Returns a Boolean value indicating whether this range and the given range contain an element in common.
  func overlaps(_ other: Range<Bound>) -> Bool

  /// Call `ClosedRange.encode`.
  func encode(to encoder: Encoder) -> Void

}
