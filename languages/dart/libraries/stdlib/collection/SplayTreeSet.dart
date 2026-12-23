import 'dart:collection';

/// A Set of objects that can be ordered relative to each other.
///
/// The set is based on a self-balancing binary tree. It allows most operations in amortized logarithmic time.
class SplayTreeSet {

  /// Creates a SplayTreeSet that contains all `elements`.
  ///
  /// The set works as if created by `SplayTreeSet<E>(compare, isValidKey)`.
  SplayTreeSet.from(Iterable elements, [ int compare( E key1, E key2 )?, bool isValidKey( dynamic )? ]);

  /// Create a new SplayTreeSet with the given compare function.
  ///
  /// If the `compare` function is omitted, it defaults to Comparable.compare, and the elements must be comparable.
  SplayTreeSet([ int compare( E key1, E key2 )?, bool isValidKey( dynamic )? ]);

  /// Creates a SplayTreeSet from `elements`.
  ///
  /// The set works as if created by `new SplayTreeSet<E>(compare, isValidKey)`.
  SplayTreeSet.of(Iterable<E> elements, [ int compare( E key1, E key2 )?, bool isValidKey( dynamic )? ]);

  /// Adds `value` to the set.
  ///
  /// Returns `true` if `value` (or an equal value) was not yet in the set. Otherwise returns `false` and the set is not changed.
  bool add(E element);

  /// Adds all `elements` to this set.
  ///
  /// Equivalent to adding each element in `elements` using add, but some collections may be able to optimize it.
  void addAll(Iterable<E> elements);

  /// A view of this iterable as an iterable of `R` instances.
  ///
  /// If this iterable only contains instances of `R`, all operations will work correctly. If any operation tries to access an element that is not an instance of `R`, the access will throw instead.
  Set<R> cast<R>();

  /// Removes all elements from the set.
  void clear();

  /// Whether the collection contains an element equal to `element`.
  ///
  /// This operation will check each element in order for being equal to `element`, unless it has a more efficient way to find an element equal to `element`. Stops iterating on the first equal element.
  bool contains(Object? element);

  /// Creates a new set with the elements of this that are not in `other`.
  ///
  /// That is, the returned set contains all the elements of this Set that are not elements of `other` according to `other.contains`.
  Set<E> difference(Set<Object?> other);

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  E first;

  /// Creates a new set which is the intersection between this set and `other`.
  ///
  /// That is, the returned set contains all the elements of this Set that are also elements of `other` according to `other.contains`.
  Set<E> intersection(Set<Object?> other);

  /// Whether this collection has no elements.
  ///
  /// May be computed by checking if `iterator.moveNext()` returns `false`.
  bool isEmpty;

  /// Whether this collection has at least one element.
  ///
  /// May be computed by checking if `iterator.moveNext()` returns `true`.
  bool isNotEmpty;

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

  /// If an object equal to `object` is in the set, return it.
  ///
  /// Checks whether `object` is in the set, like contains, and if so, returns the object in the set, otherwise returns `null`.
  E? lookup(Object? object);

  /// Removes `value` from the set.
  ///
  /// Returns `true` if `value` was in the set, and `false` if not. The method has no effect if `value` was not in the set.
  bool remove(Object? object);

  /// Removes each element of `elements` from this set.
  void removeAll(Iterable<Object?> elements);

  /// Removes all elements of this set that are not elements in `elements`.
  ///
  /// Checks for each element of `elements` whether there is an element in this set that is equal to it (according to `this.contains`), and if so, the equal element in this set is retained, and elements that are not equal to any element in `elements` are removed.
  void retainAll(Iterable<Object?> elements);

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  E single;

  /// Creates a Set containing the same elements as this iterable.
  ///
  /// The set may contain fewer elements than the iterable, if the iterable contains an element more than once, or it contains one or more elements that are equal. The order of the elements in the set is not guaranteed to be the same as for the iterable.
  Set<E> toSet();

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Creates a new set which contains all the elements of this set and `other`.
  ///
  /// That is, the returned set contains all the elements of this Set and all the elements of `other`.
  Set<E> union(Set<E> other);

}
