import 'dart:collection';

/// An unmodifiable Set view of another Set.
///
/// Methods that could change the set, such as `add` and `remove`, must not be called.
class UnmodifiableSetView extends SetBase implements Set {

  /// Creates an UnmodifiableSetView of `source`.
  UnmodifiableSetView(Set<E> source);

  /// This operation is not supported by an unmodifiable set.
  bool add(E value);

  /// This operation is not supported by an unmodifiable set.
  void addAll(Iterable<E> elements);

  /// This operation is not supported by an unmodifiable set.
  void clear();

  /// Whether `value` is in the set.
  bool contains(Object? element);

  /// An iterator that iterates over the elements of this set.
  ///
  /// The order of iteration is defined by the individual `Set` implementation, but must be consistent between changes to the set.
  Iterator<E> iterator;

  /// The number of elements in this Iterable.
  ///
  /// Counting all elements may involve iterating through all elements and can therefore be slow. Some iterables have a more efficient way to find the number of elements. These must override the default implementation of `length`.
  int length;

  /// If an object equal to `object` is in the set, return it.
  ///
  /// Checks whether `object` is in the set, like contains, and if so, returns the object in the set, otherwise returns `null`.
  E? lookup(Object? element);

  /// This operation is not supported by an unmodifiable set.
  bool remove(Object? value);

  /// This operation is not supported by an unmodifiable set.
  void removeAll(Iterable<Object?> elements);

  /// This operation is not supported by an unmodifiable set.
  void removeWhere(bool test( E value ));

  /// This operation is not supported by an unmodifiable set.
  void retainAll(Iterable<Object?> elements);

  /// This operation is not supported by an unmodifiable set.
  void retainWhere(bool test( E value ));

  /// Creates a Set with the same elements and behavior as this `Set`.
  ///
  /// The returned set behaves the same as this set with regard to adding and removing elements. It initially contains the same elements. If this set specifies an ordering of the elements, the returned set will have the same order.
  Set<E> toSet();

}
