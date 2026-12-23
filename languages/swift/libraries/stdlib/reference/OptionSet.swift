/// Operations declared on `OptionSet` by the Swift standard library.
extension OptionSet {

  /// Returns a new option set of the elements contained in this set, in the given set, or in both.
  func union(_ other: Self) -> Self

  /// Returns a new option set with only the elements contained in both this set and the given set.
  func intersection(_ other: Self) -> Self

  /// Returns a new option set with the elements contained in this set or in the given set, but not in both.
  func symmetricDifference(_ other: Self) -> Self

  /// Returns a Boolean value that indicates whether a given element is a member of the option set.
  func contains(_ member: Self) -> Bool

  /// Adds the given element to the option set if it is not already a member.
  func insert(_ newMember: Element) -> (inserted: Bool, memberAfterInsert: Element)

  /// Removes the given element and all elements subsumed by it.
  func remove(_ member: Element) -> Element?

  /// Inserts the given element into the set.
  func update(with newMember: Element) -> Element?

  /// Inserts the elements of another set into this option set.
  func formUnion(_ other: Self) -> Void

  /// Removes all elements of this option set that are not also present in the given set.
  func formIntersection(_ other: Self) -> Void

  /// Replaces this set with a new set containing all elements contained in either this set or the given set, but not in both.
  func formSymmetricDifference(_ other: Self) -> Void

}
