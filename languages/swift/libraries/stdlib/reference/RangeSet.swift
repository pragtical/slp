/// Operations declared on `RangeSet` by the Swift standard library.
extension RangeSet {

  /// A collection of the ranges that make up the range set.
  var ranges: Ranges

  /// A Boolean value indicating whether the range set is empty.
  var isEmpty: Bool

  /// Returns a Boolean value indicating whether the given value is contained by the ranges in the range set.
  func contains(_ value: Bound) -> Bool

  /// Inserts the given range into the range set.
  func insert(contentsOf range: Range<Bound>) -> Void

  /// Removes the given range from the range set.
  func remove(contentsOf range: Range<Bound>) -> Void

  /// Call `RangeSet.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Inserts a range that contains only the specified index into the range set.
  func insert(_ index: Bound, within collection: C) -> Bool

  /// Removes the range that contains only the specified index from the range set.
  func remove(_ index: Bound, within collection: C) -> Void

  /// Adds the contents of the given range set to this range set.
  func formUnion(_ other: RangeSet<Bound>) -> Void

  /// Removes the contents of this range set that aren't also in the given range set.
  func formIntersection(_ other: RangeSet<Bound>) -> Void

  /// Removes the contents of this range set that are also in the given set and adds the contents of the given set that are not already in this range set.
  func formSymmetricDifference(_ other: RangeSet<Bound>) -> Void

  /// Removes the contents of the given range set from this range set.
  func subtract(_ other: RangeSet<Bound>) -> Void

  /// Returns a new range set containing the contents of both this set and the given set.
  func union(_ other: RangeSet<Bound>) -> RangeSet<Bound>

  /// Returns a new range set containing the contents of both this set and the given set.
  func intersection(_ other: RangeSet<Bound>) -> RangeSet<Bound>

  /// Returns a new range set representing the values in this range set or the given range set, but not both.
  func symmetricDifference(_ other: RangeSet<Bound>) -> RangeSet<Bound>

  /// Returns a new set containing the contents of this range set that are not also in the given range set.
  func subtracting(_ other: RangeSet<Bound>) -> RangeSet<Bound>

  /// Returns a Boolean value that indicates whether this range set is a subset of the given set.
  func isSubset(of other: RangeSet<Bound>) -> Bool

  /// Returns a Boolean value that indicates whether this range set is a superset of the given set.
  func isSuperset(of other: RangeSet<Bound>) -> Bool

  /// Returns a Boolean value that indicates whether this range set is a strict subset of the given set.
  func isStrictSubset(of other: RangeSet<Bound>) -> Bool

  /// Returns a Boolean value that indicates whether this range set is a strict superset of the given set.
  func isStrictSuperset(of other: RangeSet<Bound>) -> Bool

  /// Returns a Boolean value that indicates whether this range set set has no members in common with the given set.
  func isDisjoint(_ other: RangeSet<Bound>) -> Bool

  /// Read the property `RangeSet.description` for a value of type `String`.
  var description: String

  /// Read the property `RangeSet.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `RangeSet.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Read the property `RangeSet.count` for a value of type `Int`.
  var count: Int

}
