import 'dart:collection';

/// An unordered hash-table based Set implementation.
///
/// The elements of a `HashSet` must have consistent equality and hashCode implementations. This means that the equals operation must define a stable equivalence relation on the elements (reflexive, symmetric, transitive, and consistent over time), and that the hashCode must be consistent with equality, so that it's the same for objects that are considered equal.
class HashSet implements Set {

  /// Create a hash set containing all `elements`.
  ///
  /// Creates a hash set as by `HashSet<E>()` and adds all given `elements` to the set. The elements are added in order. If `elements` contains two entries that are equal, but not identical, then the first one is the one in the resulting set.
  HashSet.from(Iterable elements);

  /// Creates an unordered identity-based set.
  ///
  /// Effectively shorthand for:
  HashSet.identity();

  /// Create a hash set using the provided `equals` as equality.
  ///
  /// The provided `equals` must define a stable equivalence relation, and `hashCode` must be consistent with `equals`.
  HashSet({ bool equals( E, E )?, int hashCode( E )?, bool isValidKey( dynamic )?, });

  /// Create a hash set containing all `elements`.
  ///
  /// Creates a hash set as by `HashSet<E>()` and adds all given `elements` to the set. The elements are added in order. If `elements` contains two entries that are equal, but not identical, then the first one is the one in the resulting set. Example:
  HashSet.of(Iterable<E> elements);

  /// Provides an iterator that iterates over the elements of this set.
  ///
  /// The order of iteration is unspecified, but is consistent between changes to the set.
  Iterator<E> iterator;

}
