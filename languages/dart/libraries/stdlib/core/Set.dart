/// A collection of objects in which each object can occur only once.
///
/// That is, for each object of the element type, the object is either considered to be in the set, or to not be in the set.
class Set implements Iterable {

  /// Creates a Set that contains all `elements`.
  ///
  /// All the `elements` should be instances of `E`. The `elements` iterable itself can have any type, so this constructor can be used to down-cast a `Set`, for example as:
  Set.from(Iterable elements);

  /// Creates an empty identity Set.
  ///
  /// The created Set is a LinkedHashSet that uses identity as equality relation.
  Set.identity();

  /// Creates an empty Set.
  ///
  /// The created Set is a plain LinkedHashSet. As such, it considers elements that are equal (using operator ==) to be indistinguishable, and requires them to have a compatible Object.hashCode implementation.
  Set();

  /// Creates a Set from `elements`.
  ///
  /// The created Set is a LinkedHashSet. As such, it considers elements that are equal (using operator ==) to be indistinguishable, and requires them to have a compatible Object.hashCode implementation.
  Set.of(Iterable<E> elements);

  /// Creates an unmodifiable Set from `elements`.
  ///
  /// The new set behaves like the result of Set.of, except that the set returned by this constructor is not modifiable.
  Set.unmodifiable(Iterable<E> elements);

  /// Adds `value` to the set.
  ///
  /// Returns `true` if `value` (or an equal value) was not yet in the set. Otherwise returns `false` and the set is not changed.
  bool add(E value);

  /// Adds all `elements` to this set.
  ///
  /// Equivalent to adding each element in `elements` using add, but some collections may be able to optimize it.
  void addAll(Iterable<E> elements);

  /// Provides a view of this set as a set of `R` instances.
  ///
  /// If this set contains only instances of `R`, all read operations will work correctly. If any operation tries to access an element that is not an instance of `R`, the access will throw instead.
  Set<R> cast<R>();

  /// Adapts `source` to be a `Set<T>`.
  ///
  /// If `newSet` is provided, it is used to create the new sets returned by toSet, union, and is also used for intersection and difference. If `newSet` is omitted, it defaults to creating a new set using the default Set constructor, and intersection and difference returns an adapted version of calling the same method on the source.
  static Set<T> castFrom<S, T>(Set<S> source, { Set<R> newSet<R>()?, });

  /// Removes all elements from the set.
  void clear();

  /// Whether `value` is in the set.
  bool contains(Object? value);

  /// Whether this set contains all the elements of `other`.
  bool containsAll(Iterable<Object?> other);

  /// Creates a new set with the elements of this that are not in `other`.
  ///
  /// That is, the returned set contains all the elements of this Set that are not elements of `other` according to `other.contains`.
  Set<E> difference(Set<Object?> other);

  /// Creates a new set which is the intersection between this set and `other`.
  ///
  /// That is, the returned set contains all the elements of this Set that are also elements of `other` according to `other.contains`.
  Set<E> intersection(Set<Object?> other);

  /// An iterator that iterates over the elements of this set.
  ///
  /// The order of iteration is defined by the individual `Set` implementation, but must be consistent between changes to the set.
  Iterator<E> iterator;

  /// If an object equal to `object` is in the set, return it.
  ///
  /// Checks whether `object` is in the set, like contains, and if so, returns the object in the set, otherwise returns `null`.
  E? lookup(Object? object);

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

  /// Creates a Set with the same elements and behavior as this `Set`.
  ///
  /// The returned set behaves the same as this set with regard to adding and removing elements. It initially contains the same elements. If this set specifies an ordering of the elements, the returned set will have the same order.
  Set<E> toSet();

  /// Creates a new set which contains all the elements of this set and `other`.
  ///
  /// That is, the returned set contains all the elements of this Set and all the elements of `other`.
  Set<E> union(Set<E> other);

}
