/// Operations declared on `SetAlgebra` by the Swift standard library.
extension SetAlgebra {

  /// Removes the elements of the given set from this set.
  func subtract(_ other: Self) -> Void

  /// Returns a Boolean value that indicates whether the set is a subset of another set.
  func isSubset(of other: Self) -> Bool

  /// Returns a Boolean value that indicates whether the set is a superset of the given set.
  func isSuperset(of other: Self) -> Bool

  /// Returns a Boolean value that indicates whether the set has no members in common with the given set.
  func isDisjoint(with other: Self) -> Bool

  /// Returns a new set containing the elements of this set that do not occur in the given set.
  func subtracting(_ other: Self) -> Self

  /// A Boolean value that indicates whether the set has no elements.
  var isEmpty: Bool

  /// Returns a Boolean value that indicates whether this set is a strict superset of the given set.
  func isStrictSuperset(of other: Self) -> Bool

  /// Returns a Boolean value that indicates whether this set is a strict subset of the given set.
  func isStrictSubset(of other: Self) -> Bool

}
