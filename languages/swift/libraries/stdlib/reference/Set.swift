/// Operations declared on `Set` by the Swift standard library.
extension Set {

  /// Encodes the elements of this set into the given encoder in an unkeyed container.
  func encode(to encoder: any Encoder) -> Void

  /// Returns an iterator over the members of the set.
  func makeIterator() -> Iterator

  /// Returns a Boolean value that indicates whether the given element exists in the set.
  func contains(_ member: Element) -> Bool

  /// Returns a new set containing the elements of the set that satisfy the given predicate.
  func filter(_ isIncluded: (Element) throws(E) -> Bool) -> Set

  /// The starting position for iterating members of the set.
  var startIndex: Index

  /// The "past the end" position for the set---that is, the position one greater than the last valid subscript argument.
  var endIndex: Index

  /// Call `Set.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `Set.formIndex`.
  func formIndex(after i: inout Index) -> Void

  /// Returns the index of the given element in the set, or `nil` if the element is not a member of the set.
  func firstIndex(of member: Element) -> Index?

  /// The number of elements in the set.
  var count: Int

  /// A Boolean value that indicates whether the set is empty.
  var isEmpty: Bool

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// Inserts the given element in the set if it is not already present.
  func insert(_ newMember: Element) -> (inserted: Bool, memberAfterInsert: Element)

  /// Inserts the given element into the set unconditionally.
  func update(with newMember: Element) -> Element?

  /// Removes the specified element from the set.
  func remove(_ member: Element) -> Element?

  /// Removes the element at the given index of the set.
  func remove(at position: Index) -> Element

  /// Removes all members from the set.
  func removeAll(keepingCapacity keepCapacity: Bool = false) -> Void

  /// Removes the first element of the set.
  func removeFirst() -> Element

  /// Returns a Boolean value that indicates whether the set is a subset of the given sequence.
  func isSubset(of possibleSuperset: S) -> Bool

  /// Returns a Boolean value that indicates whether the set is a strict subset of the given sequence.
  func isStrictSubset(of possibleStrictSuperset: S) -> Bool

  /// Returns a Boolean value that indicates whether the set is a superset of the given sequence.
  func isSuperset(of possibleSubset: S) -> Bool

  /// Returns a Boolean value that indicates whether the set is a strict superset of the given sequence.
  func isStrictSuperset(of possibleStrictSubset: S) -> Bool

  /// Returns a Boolean value that indicates whether the set has no members in common with the given sequence.
  func isDisjoint(with other: S) -> Bool

  /// Returns a new set with the elements of both this set and the given sequence.
  func union(_ other: S) -> Set<Element>

  /// Inserts the elements of the given sequence into the set.
  func formUnion(_ other: S) -> Void

  /// Returns a new set containing the elements of this set that do not occur in the given sequence.
  func subtracting(_ other: S) -> Set<Element>

  /// Removes the elements of the given sequence from the set.
  func subtract(_ other: S) -> Void

  /// Returns a new set with the elements that are common to both this set and the given sequence.
  func intersection(_ other: S) -> Set<Element>

  /// Removes the elements of the set that aren't also in the given sequence.
  func formIntersection(_ other: S) -> Void

  /// Returns a new set with the elements that are either in this set or in the given sequence, but not in both.
  func symmetricDifference(_ other: S) -> Set<Element>

  /// Replace this set with the elements contained in this set or the given set, but not both.
  func formSymmetricDifference(_ other: S) -> Void

  /// A string that represents the contents of the set.
  var description: String

  /// A string that represents the contents of the set, suitable for debugging.
  var debugDescription: String

  /// Removes the elements of the given set from this set.
  func subtract(_ other: Set<Element>) -> Void

  /// Returns a Boolean value that indicates whether this set is a subset of the given set.
  func isSubset(of other: Set<Element>) -> Bool

  /// Returns a Boolean value that indicates whether this set is a superset of the given set.
  func isSuperset(of other: Set<Element>) -> Bool

  /// Returns a Boolean value that indicates whether this set has no members in common with the given set.
  func isDisjoint(with other: Set<Element>) -> Bool

  /// Returns a new set containing the elements of this set that do not occur in the given set.
  func subtracting(_ other: Set<Element>) -> Set<Element>

  /// Returns a Boolean value that indicates whether the set is a strict superset of the given sequence.
  func isStrictSuperset(of other: Set<Element>) -> Bool

  /// Returns a Boolean value that indicates whether the set is a strict subset of the given sequence.
  func isStrictSubset(of other: Set<Element>) -> Bool

  /// Returns a new set with the elements that are common to both this set and the given sequence.
  func intersection(_ other: Set<Element>) -> Set<Element>

  /// Removes the elements of the set that are also in the given sequence and adds the members of the sequence that are not already in the set.
  func formSymmetricDifference(_ other: Set<Element>) -> Void

  /// Advances to the next element and returns it, or `nil` if no next element exists.
  func next() -> Element?

  /// A mirror that reflects the iterator.
  var customMirror: Mirror

  /// Removes and returns the first element of the set.
  func popFirst() -> Element?

  /// The total number of elements that the set can contain without allocating new storage.
  var capacity: Int

  /// Returns a boolean value indicating whether this set is identical to `other`.
  func isTriviallyIdentical(to other: Self) -> Bool

  /// Call `Set.insert` for a value of type `(inserted: Bool, memberAfterInsert: ConcreteElement)`.
  func insert(_ newMember: ConcreteElement) -> (inserted: Bool, memberAfterInsert: ConcreteElement)

  /// Call `Set.update` for a value of type `ConcreteElement?`.
  func update(with newMember: ConcreteElement) -> ConcreteElement?

  /// Call `Set.remove` for a value of type `ConcreteElement?`.
  func remove(_ member: ConcreteElement) -> ConcreteElement?

}
