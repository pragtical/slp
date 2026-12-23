/// A collection of values, or "elements", that can be accessed sequentially.
///
/// The elements of the iterable are accessed by getting an Iterator using the iterator getter, and using it to step through the values. Stepping with the iterator is done by calling Iterator.moveNext, and if the call returns `true`, the iterator has now moved to the next element, which is then available as Iterator.current. If the call returns `false`, there are no more elements. The Iterator.current value must only be used when the most recent call to Iterator.moveNext has returned `true`. If it is used before calling Iterator.moveNext the first time on an iterator, or after a call has returned false or has thrown an error, reading Iterator.current may throw or may return an arbitrary value.
class Iterable {

  /// Creates an empty iterable.
  ///
  /// The empty iterable has no elements, and iterating it always stops immediately.
  Iterable.empty();

  /// Creates an `Iterable` which generates its elements dynamically.
  ///
  /// The generated iterable has `count` elements, and the element at index `n` is computed by calling `generator(n)`. Values are not cached, so each iteration computes the values again.
  Iterable.generate(int count, [ E generator( int index )? ]);

  /// Declared by `dart:core`. Use `Iterable();` on `Iterable`.
  Iterable();

  /// Creates an Iterable from the Iterator factory.
  ///
  /// The returned iterable creates a new iterator each time iterator is read, by calling the provided `iteratorFactory` function. The `iteratorFactory` function must return a new instance of `Iterator<E>` on each call.
  ///
  /// Available since Dart 3.8.
  Iterable.withIterator(Iterator<E> iteratorFactory());

  /// Checks whether any element of this iterable satisfies `test`.
  ///
  /// Checks every element in iteration order, and returns `true` if any of them make `test` return `true`, otherwise returns false. Returns `false` if the iterable is empty.
  bool any(bool test( E element ));

  /// A view of this iterable as an iterable of `R` instances.
  ///
  /// If this iterable only contains instances of `R`, all operations will work correctly. If any operation tries to access an element that is not an instance of `R`, the access will throw instead.
  Iterable<T> cast<R>();

  /// Adapts `source` to be an `Iterable<T>`.
  ///
  /// Any time the iterable would produce an element that is not a `T`, the element access will throw. If all elements of `source` are actually instances of `T`, or if only elements that are actually instances of `T` are accessed, then the resulting iterable can be used as an `Iterable<T>`.
  static Iterable<T> castFrom<S, T>(Iterable<S> source);

  /// Whether the collection contains an element equal to `element`.
  ///
  /// This operation will check each element in order for being equal to `element`, unless it has a more efficient way to find an element equal to `element`. Stops iterating on the first equal element.
  bool contains(Object? element);

  /// Returns the `index`th element.
  ///
  /// The `index` must be non-negative and less than length. Index zero represents the first element (so `iterable.elementAt(0)` is equivalent to `iterable.first`).
  E elementAt(int index);

  /// Checks whether every element of this iterable satisfies `test`.
  ///
  /// Checks every element in iteration order, and returns `false` if any of them make `test` return `false`, otherwise returns `true`. Returns `true` if the iterable is empty.
  bool every(bool test( E element ));

  /// Expands each element of this Iterable into zero or more elements.
  ///
  /// The resulting Iterable runs through the elements returned by `toElements` for each element of this, in iteration order.
  Iterable<T> expand<T>(Iterable<T> toElements( E element ));

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  E first;

  /// The first element that satisfies the given predicate `test`.
  ///
  /// Iterates through elements and returns the first to satisfy `test`.
  E firstWhere(bool test( E element ), { E orElse()?, });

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
  void forEach(void action( E element ));

  /// Whether this collection has no elements.
  ///
  /// May be computed by checking if `iterator.moveNext()` returns `false`.
  bool isEmpty;

  /// Whether this collection has at least one element.
  ///
  /// May be computed by checking if `iterator.moveNext()` returns `true`.
  bool isNotEmpty;

  /// Converts an `Iterable` to a string.
  ///
  /// Converts each elements to a string, and separates the results by ", ". Then wraps the result in `leftDelimiter` and `rightDelimiter`.
  static String iterableToFullString(Iterable iterable, [ String leftDelimiter = '(', String rightDelimiter = ')' ]);

  /// Convert an `Iterable` to a string like Iterable.toString.
  ///
  /// Allows using other delimiters than '(' and ')'.
  static String iterableToShortString(Iterable iterable, [ String leftDelimiter = '(', String rightDelimiter = ')' ]);

  /// A new `Iterator` that allows iterating the elements of this `Iterable`.
  ///
  /// Iterable classes may specify the iteration order of their elements (for example List always iterate in index order), or they may leave it unspecified (for example a hash-based Set may iterate in any order).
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
  E lastWhere(bool test( E element ), { E orElse()?, });

  /// The number of elements in this Iterable.
  ///
  /// Counting all elements may involve iterating through all elements and can therefore be slow. Some iterables have a more efficient way to find the number of elements. These must override the default implementation of `length`.
  int length;

  /// The current elements of this iterable modified by `toElement`.
  ///
  /// Returns a new lazy Iterable with elements that are created by calling `toElement` on each element of this `Iterable` in iteration order.
  Iterable<T> map<T>(T toElement( E e ));

  /// Reduces a collection to a single value by iteratively combining elements of the collection using the provided function.
  ///
  /// The iterable must have at least one element. If it has only one element, that element is returned.
  E reduce(E combine( E value, E element ));

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  E single;

  /// The single element that satisfies `test`.
  ///
  /// Checks elements to see if `test(element)` returns true. If exactly one element satisfies `test`, that element is returned. If more than one matching element is found, throws StateError. If no matching element is found, returns the result of `orElse`. If `orElse` is omitted, it defaults to throwing a StateError.
  E singleWhere(bool test( E element ), { E orElse()?, });

  /// Creates an Iterable that provides all but the first `count` elements.
  ///
  /// When the returned iterable is iterated, it starts iterating over `this`, first skipping past the initial `count` elements. If `this` has fewer than `count` elements, then the resulting Iterable is empty. After that, the remaining elements are iterated in the same order as in this iterable.
  Iterable<E> skip(int count);

  /// Creates an `Iterable` that skips leading elements while `test` is satisfied.
  ///
  /// The filtering happens lazily. Every new Iterator of the returned iterable iterates over all elements of `this`.
  Iterable<E> skipWhile(bool test( E element ));

  /// Creates a lazy iterable of the `count` first elements of this iterable.
  ///
  /// The returned `Iterable` may contain fewer than `count` elements, if `this` contains fewer than `count` elements.
  Iterable<E> take(int count);

  /// Creates a lazy iterable of the leading elements satisfying `test`.
  ///
  /// The filtering happens lazily. Every new iterator of the returned iterable starts iterating over the elements of `this`.
  Iterable<E> takeWhile(bool test( E element ));

  /// Creates a List containing the elements of this Iterable.
  ///
  /// The elements are in iteration order. The list is fixed-length if `growable` is false.
  List<E> toList({ bool growable = true, });

  /// Creates a Set containing the same elements as this iterable.
  ///
  /// The set may contain fewer elements than the iterable, if the iterable contains an element more than once, or it contains one or more elements that are equal. The order of the elements in the set is not guaranteed to be the same as for the iterable.
  Set<E> toSet();

  /// Returns a string representation of (some of) the elements of `this`.
  ///
  /// Elements are represented by their own `toString` results.
  String toString();

  /// Creates a new lazy Iterable with all elements that satisfy the predicate `test`.
  ///
  /// The matching elements have the same order in the returned iterable as they have in iterator.
  Iterable<E> where(bool test( E element ));

  /// Creates a new lazy Iterable with all elements that have type `T`.
  ///
  /// The matching elements have the same order in the returned iterable as they have in iterator.
  Iterable<T> whereType<T>();

}
