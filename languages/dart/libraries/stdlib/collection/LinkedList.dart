import 'dart:collection';

/// A specialized double-linked list of elements that extends LinkedListEntry.
///
/// This is not a generic data structure. It only accepts elements that extend the LinkedListEntry class. See the Queue implementations for generic collections that allow constant time adding and removing at the ends.
class LinkedList extends Iterable {

  /// Constructs a new empty linked list.
  LinkedList();

  /// Adds `entry` to the end of the linked list.
  void add(E entry);

  /// Adds `entries` to the end of the linked list.
  void addAll(Iterable<E> entries);

  /// Adds `entry` to the beginning of the linked list.
  void addFirst(E entry);

  /// Remove all elements from this linked list.
  void clear();

  /// Whether `entry` is a LinkedListEntry belonging to this list.
  ///
  /// The `entry` is considered as belonging to this list if its LinkedListEntry.list is this list.
  bool contains(Object? entry);

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  E first;

  /// Call `action` with each entry in this linked list.
  ///
  /// It's an error if `action` modifies the linked list.
  void forEach(void action( E entry ));

  /// Whether this collection has no elements.
  ///
  /// May be computed by checking if `iterator.moveNext()` returns `false`.
  bool isEmpty;

  /// A new `Iterator` that allows iterating the elements of this `Iterable`.
  ///
  /// Iterable classes may specify the iteration order of their elements (for example List always iterate in index order), or they may leave it unspecified (for example a hash-based Set may iterate in any order).
  Iterator<E> iterator;

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  E last;

  /// The number of elements in this Iterable.
  ///
  /// Counting all elements may involve iterating through all elements and can therefore be slow. Some iterables have a more efficient way to find the number of elements. These must override the default implementation of `length`.
  int length;

  /// Removes `entry` from the linked list.
  ///
  /// Returns false and does nothing if `entry` is not in this linked list.
  bool remove(E entry);

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  E single;

}
