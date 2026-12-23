import 'dart:collection';

/// Abstract implementation of a list.
///
/// `ListBase` can be used as a base class for implementing the `List` interface.
class ListBase implements List {

  /// Declared by `dart:collection`. Use `ListBase();` on `ListBase`.
  ListBase();

  /// Adds `value` to the end of this list, extending the length by one.
  ///
  /// The list must be growable.
  void add(E element);

  /// Appends all objects of `iterable` to the end of this list.
  ///
  /// Extends the length of the list by the number of objects in `iterable`. The list must be growable.
  void addAll(Iterable<E> iterable);

  /// Checks whether any element of this iterable satisfies `test`.
  ///
  /// Checks every element in iteration order, and returns `true` if any of them make `test` return `true`, otherwise returns false. Returns `false` if the iterable is empty.
  bool any(bool test( E element ));

  /// An unmodifiable Map view of this list.
  ///
  /// The map uses the indices of this list as keys and the corresponding objects as values. The `Map.keys` Iterable iterates the indices of this list in numerical order.
  Map<int, E> asMap();

  /// Returns a view of this list as a list of `R` instances.
  ///
  /// If this list contains only instances of `R`, all read operations will work correctly. If any operation tries to read an element that is not an instance of `R`, the access will throw instead.
  List<R> cast<R>();

  /// Removes all objects from this list; the length of the list becomes zero.
  ///
  /// The list must be growable.
  void clear();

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
  Iterable<T> expand<T>(Iterable<T> f( E element ));

  /// Overwrites a range of elements with `fillValue`.
  ///
  /// Sets the positions greater than or equal to `start` and less than `end`, to `fillValue`.
  void fillRange(int start, int end, [ E? fill ]);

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

  /// Creates an Iterable that iterates over a range of elements.
  ///
  /// The returned iterable iterates over the elements of this list with positions greater than or equal to `start` and less than `end`.
  Iterable<E> getRange(int start, int end);

  /// The first index of `element` in this list.
  ///
  /// Searches the list from index `start` to the end of the list. The first time an object `o` is encountered so that `o == element`, the index of `o` is returned.
  int indexOf(Object? element, [ int start = 0 ]);

  /// The first index in the list that satisfies the provided `test`.
  ///
  /// Searches the list from index `start` to the end of the list. The first time an object `o` is encountered so that `test(o)` is true, the index of `o` is returned.
  int indexWhere(bool test( E element ), [ int start = 0 ]);

  /// Inserts `element` at position `index` in this list.
  ///
  /// This increases the length of the list by one and shifts all objects at or after the index towards the end of the list.
  void insert(int index, E element);

  /// Inserts all objects of `iterable` at position `index` in this list.
  ///
  /// This increases the length of the list by the length of `iterable` and shifts all later objects towards the end of the list.
  void insertAll(int index, Iterable<E> iterable);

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

  /// Converts each element to a String and concatenates the strings.
  ///
  /// Iterates through elements of this iterable, converts each one to a String by calling Object.toString, and then concatenates the strings, with the `separator` string interleaved between the elements.
  String join([ String separator = "" ]);

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  E last;

  /// The last index of `element` in this list.
  ///
  /// Searches the list backwards from index `start` to 0.
  int lastIndexOf(Object? element, [ int? start ]);

  /// The last index in the list that satisfies the provided `test`.
  ///
  /// Searches the list from index `start` to 0. The first time an object `o` is encountered so that `test(o)` is true, the index of `o` is returned. If `start` is omitted, it defaults to the length of the list.
  int lastIndexWhere(bool test( E element ), [ int? start ]);

  /// The last element that satisfies the given predicate `test`.
  ///
  /// An iterable that can access its elements directly may check its elements in any order (for example a list starts by checking the last element and then moves towards the start of the list). The default implementation iterates elements in iteration order, checks `test(element)` for each, and finally returns that last one that matched.
  E lastWhere(bool test( E element ), { E orElse()?, });

  /// Converts a List to a String.
  ///
  /// Converts `list` to a string by converting each element to a string (by calling Object.toString), joining them with ", ", and wrapping the result in `[` and `]`.
  static String listToString(List<Object?> list);

  /// The current elements of this iterable modified by `toElement`.
  ///
  /// Returns a new lazy Iterable with elements that are created by calling `toElement` on each element of this `Iterable` in iteration order.
  Iterable<T> map<T>(T f( E element ));

  /// Returns the concatenation of this list and `other`.
  ///
  /// Returns a new list containing the elements of this list followed by the elements of `other`.
  List<E> operator +(List<E> other);

  /// Reduces a collection to a single value by iteratively combining elements of the collection using the provided function.
  ///
  /// The iterable must have at least one element. If it has only one element, that element is returned.
  E reduce(E combine( E previousValue, E element ));

  /// Removes the first occurrence of `value` from this list.
  ///
  /// Returns true if `value` was in the list, false otherwise. The list must be growable.
  bool remove(Object? element);

  /// Removes the object at position `index` from this list.
  ///
  /// This method reduces the length of `this` by one and moves all later objects down by one position.
  E removeAt(int index);

  /// Removes and returns the last object in this list.
  ///
  /// The list must be growable and non-empty.
  E removeLast();

  /// Removes a range of elements from the list.
  ///
  /// Removes the elements with positions greater than or equal to `start` and less than `end`, from the list. This reduces the list's length by `end - start`.
  void removeRange(int start, int end);

  /// Removes all objects from this list that satisfy `test`.
  ///
  /// An object `o` satisfies `test` if `test(o)` is true.
  void removeWhere(bool test( E element ));

  /// Replaces a range of elements with the elements of `replacements`.
  ///
  /// Removes the objects in the range from `start` to `end`, then inserts the elements of `replacements` at `start`.
  void replaceRange(int start, int end, Iterable<E> newContents);

  /// Removes all objects from this list that fail to satisfy `test`.
  ///
  /// An object `o` satisfies `test` if `test(o)` is true.
  void retainWhere(bool test( E element ));

  /// An Iterable of the objects in this list in reverse order.
  Iterable<E> reversed;

  /// Overwrites elements with the objects of `iterable`.
  ///
  /// The elements of `iterable` are written into this list, starting at position `index`. This operation does not increase the length of the list.
  void setAll(int index, Iterable<E> iterable);

  /// Writes some elements of `iterable` into a range of this list.
  ///
  /// Copies the objects of `iterable`, skipping `skipCount` objects first, into the range from `start`, inclusive, to `end`, exclusive, of this list.
  void setRange(int start, int end, Iterable<E> iterable, [ int skipCount = 0, ]);

  /// Shuffles the elements of this list randomly.
  void shuffle([ Random? random ]);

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

  /// Sorts this list according to the order specified by the `compare` function.
  ///
  /// The `compare` function must act as a Comparator.
  void sort([ int compare( E a, E b )? ]);

  /// Returns a new list containing the elements between `start` and `end`.
  ///
  /// The new list is a `List<E>` containing the elements of this list at positions greater than or equal to `start` and less than `end` in the same order as they occur in this list.
  List<E> sublist(int start, [ int? end ]);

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

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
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
