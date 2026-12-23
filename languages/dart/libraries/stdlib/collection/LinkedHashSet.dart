import 'dart:collection';

/// A LinkedHashSet is a hash-table based Set implementation.
///
/// The default implementation of Set is LinkedHashSet.
class LinkedHashSet implements Set {

  /// Create a linked hash set containing all `elements`.
  ///
  /// Creates a linked hash set as by `LinkedHashSet<E>()` and adds each element of `elements` to this set in the order they are iterated.
  LinkedHashSet.from(Iterable elements);

  /// Creates an insertion-ordered identity-based set.
  ///
  /// Effectively shorthand for:
  LinkedHashSet.identity();

  /// Create an insertion-ordered hash set using the provided `equals` and `hashCode`.
  ///
  /// The provided `equals` must define a stable equivalence relation, and `hashCode` must be consistent with `equals`.
  LinkedHashSet({ bool equals( E, E )?, int hashCode( E )?, bool isValidKey( dynamic )?, });

  /// Create a linked hash set from `elements`.
  ///
  /// Creates a linked hash set as by `LinkedHashSet<E>()` and adds each element of `elements` to this set in the order they are iterated. Example:
  LinkedHashSet.of(Iterable<E> elements);

  /// Executes a function on each element of the set.
  ///
  /// The elements are iterated in insertion order.
  void forEach(void action( E element ));

  /// Provides an iterator that iterates over the elements in insertion order.
  Iterator<E> iterator;

}
