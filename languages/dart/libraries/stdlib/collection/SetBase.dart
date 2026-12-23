import 'dart:collection';

/// Base implementation of Set.
///
/// This class provides a base implementation of a `Set` that depends only on the abstract members: add, contains, lookup, remove, iterator, length and toSet.
class SetBase implements Set {

  /// Declared by `dart:collection`. Use `SetBase();` on `SetBase`.
  SetBase();

  /// Adds `value` to the set.
  ///
  /// Returns `true` if `value` (or an equal value) was not yet in the set. Otherwise returns `false` and the set is not changed.
  bool add(E value);

  /// Adds all `elements` to this set.
  ///
  /// Equivalent to adding each element in `elements` using add, but some collections may be able to optimize it.
  void addAll(Iterable<E> elements);

  /// Checks whether any element of this iterable satisfies `test`.
  ///
  /// Checks every element in iteration order, and returns `true` if any of them make `test` return `true`, otherwise returns false. Returns `false` if the iterable is empty.
  bool any(bool test( E value ));

  /// Provides a view of this set as a set of `R` instances.
  ///
  /// If this set contains only instances of `R`, all read operations will work correctly. If any operation tries to access an element that is not an instance of `R`, the access will throw instead.
  Set<R> cast<R>();

  /// Removes all elements from the set.
  void clear();

  /// Whether `value` is in the set.
  bool contains(Object? element);

  /// Whether this set contains all the elements of `other`.
  bool containsAll(Iterable<Object?> other);

  /// Creates a new set with the elements of this that are not in `other`.
  ///
  /// That is, the returned set contains all the elements of this Set that are not elements of `other` according to `other.contains`.
  Set<E> difference(Set<Object?> other);

  /// Returns the `index`th element.
  ///
  /// The `index` must be non-negative and less than length. Index zero represents the first element (so `iterable.elementAt(0)` is equivalent to `iterable.first`).
  E elementAt(int index);

  /// Checks whether every element of this iterable satisfies `test`.
  ///
  /// Checks every element in iteration order, and returns `false` if any of them make `test` return `false`, otherwise returns `true`. Returns `true` if the iterable is empty.
  bool every(bool f( E value ));

  /// Expands each element of this Iterable into zero or more elements.
  ///
  /// The resulting Iterable runs through the elements returned by `toElements` for each element of this, in iteration order.
  Iterable<T> expand<T>(Iterable<T> f( E element ));

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  E first;

  /// The first element that satisfies the given predicate `test`.
  ///
  /// Iterates through elements and returns the first to satisfy `test`.
  E firstWhere(bool test( E value ), { E orElse()?, });

  /// Reduces a collection to a single value by iteratively combining each element of the collection with an existing value
  ///
  /// Uses `initialValue` as the initial value, then iterates through the elements and updates the value with each element using the `combine` function, as if by:
  T fold<T>(T initialValue, T combine( T previousValue, E element ));

  /// Creates the lazy concatenation of this iterable and `other`.
  ///
  /// The returned iterable will provide the same elements as this iterable, and, after that, the elements of `other`, in the same order as in the original iterables.
  Iterable<E> followedBy(Iterable<E> other);

  /// Invokes `action` on each element of this iterable in iteration order.
  ///
  /// Example:
  void forEach(void f( E element ));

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

  /// An iterator that iterates over the elements of this set.
  ///
  /// The order of iteration is defined by the individual `Set` implementation, but must be consistent between changes to the set.
  Iterator<E> iterator;

  /// Converts each element to a String and concatenates the strings.
  ///
  /// Iterates through elements of this iterable, converts each one to a String by calling Object.toString, and then concatenates the strings, with the `separator` string interleaved between the elements.
  String join([ String separator = "" ]);

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  E last;

  /// The last element that satisfies the given predicate `test`.
  ///
  /// An iterable that can access its elements directly may check its elements in any order (for example a list starts by checking the last element and then moves towards the start of the list). The default implementation iterates elements in iteration order, checks `test(element)` for each, and finally returns that last one that matched.
  E lastWhere(bool test( E value ), { E orElse()?, });

  /// The number of elements in this Iterable.
  ///
  /// Counting all elements may involve iterating through all elements and can therefore be slow. Some iterables have a more efficient way to find the number of elements. These must override the default implementation of `length`.
  int length;

  /// If an object equal to `object` is in the set, return it.
  ///
  /// Checks whether `object` is in the set, like contains, and if so, returns the object in the set, otherwise returns `null`.
  E? lookup(Object? element);

  /// The current elements of this iterable modified by `toElement`.
  ///
  /// Returns a new lazy Iterable with elements that are created by calling `toElement` on each element of this `Iterable` in iteration order.
  Iterable<T> map<T>(T f( E element ));

  /// Reduces a collection to a single value by iteratively combining elements of the collection using the provided function.
  ///
  /// The iterable must have at least one element. If it has only one element, that element is returned.
  E reduce(E combine( E value, E element ));

  /// Removes `value` from the set.
  ///
  /// Returns `true` if `value` was in the set, and `false` if not. The method has no effect if `value` was not in the set.
  bool remove(Object? value);

  /// Removes each element of `elements` from this set.
  void removeAll(Iterable<Object?> elements);

  /// Removes all elements of this set that satisfy `test`.
  void removeWhere(bool test( E value ));

  /// Removes all elements of this set that are not elements in `elements`.
  ///
  /// Checks for each element of `elements` whether there is an element in this set that is equal to it (according to `this.contains`), and if so, the equal element in this set is retained, and elements that are not equal to any element in `elements` are removed.
  void retainAll(Iterable<Object?> elements);

  /// Removes all elements of this set that fail to satisfy `test`.
  void retainWhere(bool test( E value ));

  /// Converts a Set to a String.
  ///
  /// Converts `set` to a string by converting each element to a string (by calling Object.toString), joining them with ", ", and wrapping the result in "{" and "}".
  static String setToString(Set set);

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  E single;

  /// The single element that satisfies `test`.
  ///
  /// Checks elements to see if `test(element)` returns true. If exactly one element satisfies `test`, that element is returned. If more than one matching element is found, throws StateError. If no matching element is found, returns the result of `orElse`. If `orElse` is omitted, it defaults to throwing a StateError.
  E singleWhere(bool test( E value ), { E orElse()?, });

  /// Creates an Iterable that provides all but the first `count` elements.
  ///
  /// When the returned iterable is iterated, it starts iterating over `this`, first skipping past the initial `count` elements. If `this` has fewer than `count` elements, then the resulting Iterable is empty. After that, the remaining elements are iterated in the same order as in this iterable.
  Iterable<E> skip(int n);

  /// Creates an `Iterable` that skips leading elements while `test` is satisfied.
  ///
  /// The filtering happens lazily. Every new Iterator of the returned iterable iterates over all elements of `this`.
  Iterable<E> skipWhile(bool test( E value ));

  /// Creates a lazy iterable of the `count` first elements of this iterable.
  ///
  /// The returned `Iterable` may contain fewer than `count` elements, if `this` contains fewer than `count` elements.
  Iterable<E> take(int n);

  /// Creates a lazy iterable of the leading elements satisfying `test`.
  ///
  /// The filtering happens lazily. Every new iterator of the returned iterable starts iterating over the elements of `this`.
  Iterable<E> takeWhile(bool test( E value ));

  /// Creates a List containing the elements of this Iterable.
  ///
  /// The elements are in iteration order. The list is fixed-length if `growable` is false.
  List<E> toList({ bool growable = true, });

  /// Creates a Set with the same elements and behavior as this `Set`.
  ///
  /// The returned set behaves the same as this set with regard to adding and removing elements. It initially contains the same elements. If this set specifies an ordering of the elements, the returned set will have the same order.
  Set<E> toSet();

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Creates a new set which contains all the elements of this set and `other`.
  ///
  /// That is, the returned set contains all the elements of this Set and all the elements of `other`.
  Set<E> union(Set<E> other);

  /// Creates a new lazy Iterable with all elements that satisfy the predicate `test`.
  ///
  /// The matching elements have the same order in the returned iterable as they have in iterator.
  Iterable<E> where(bool f( E value ));

  /// Creates a new lazy Iterable with all elements that have type `T`.
  ///
  /// The matching elements have the same order in the returned iterable as they have in iterator.
  Iterable<T> whereType<T>();

}
