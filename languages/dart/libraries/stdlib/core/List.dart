/// An indexable collection of objects with a length.
///
/// Subclasses of this class implement different kinds of lists. The most common kinds of lists are:
class List implements Iterable {

  /// Creates a new empty list.
  ///
  /// If `growable` is `false`, which is the default, the list is a fixed-length list of length zero. If `growable` is `true`, the list is growable and equivalent to `<E>[]`.
  List.empty({ bool growable = false, });

  /// Creates a list of the given length with `fill` at each position.
  ///
  /// The `length` must be a non-negative integer.
  List.filled(int length, E fill, { bool growable = false, });

  /// Creates a list containing all `elements`.
  ///
  /// The Iterator of `elements` provides the order of the elements.
  List.from(Iterable<Object?> elements, { bool growable = true, });

  /// Generates a list of values.
  ///
  /// Creates a list with `length` positions and fills it with values created by calling `generator` for each index in the range `0` .. `length - 1` in increasing order.
  List.generate(int length, E generator( int index ), { bool growable = true, });

  /// Creates a list from `elements`.
  ///
  /// The Iterator of `elements` provides the order of the elements.
  List.of(Iterable<E> elements, { bool growable = true, });

  /// Creates an unmodifiable list containing all `elements`.
  ///
  /// The Iterator of `elements` provides the order of the elements.
  List.unmodifiable(Iterable elements);

  /// Creates an unmodifiable list containing all `elements`.
  ///
  /// The Iterator of `elements` provides the order of the elements.
  ///
  /// Available since Dart 3.13.
  List.unmodifiableOf(Iterable<E> elements);

  /// Adds `value` to the end of this list, extending the length by one.
  ///
  /// The list must be growable.
  void add(E value);

  /// Appends all objects of `iterable` to the end of this list.
  ///
  /// Extends the length of the list by the number of objects in `iterable`. The list must be growable.
  void addAll(Iterable<E> iterable);

  /// An unmodifiable Map view of this list.
  ///
  /// The map uses the indices of this list as keys and the corresponding objects as values. The `Map.keys` Iterable iterates the indices of this list in numerical order.
  Map<int, E> asMap();

  /// Returns a view of this list as a list of `R` instances.
  ///
  /// If this list contains only instances of `R`, all read operations will work correctly. If any operation tries to read an element that is not an instance of `R`, the access will throw instead.
  List<R> cast<R>();

  /// Adapts `source` to be a `List<T>`.
  ///
  /// Any time the list would produce an element that is not a `T`, the element access will throw.
  static List<T> castFrom<S, T>(List<S> source);

  /// Removes all objects from this list; the length of the list becomes zero.
  ///
  /// The list must be growable.
  void clear();

  /// Copy a range of one list into another list.
  ///
  /// This is a utility function that can be used to implement methods like setRange.
  static void copyRange<T>(List<T> target, int at, List<T> source, [ int? start, int? end, ]);

  /// Overwrites a range of elements with `fillValue`.
  ///
  /// Sets the positions greater than or equal to `start` and less than `end`, to `fillValue`.
  void fillRange(int start, int end, [ E? fillValue ]);

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  E first;

  /// Creates an Iterable that iterates over a range of elements.
  ///
  /// The returned iterable iterates over the elements of this list with positions greater than or equal to `start` and less than `end`.
  Iterable<E> getRange(int start, int end);

  /// The first index of `element` in this list.
  ///
  /// Searches the list from index `start` to the end of the list. The first time an object `o` is encountered so that `o == element`, the index of `o` is returned.
  int indexOf(E element, [ int start = 0 ]);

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

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  E last;

  /// The last index of `element` in this list.
  ///
  /// Searches the list backwards from index `start` to 0.
  int lastIndexOf(E element, [ int? start ]);

  /// The last index in the list that satisfies the provided `test`.
  ///
  /// Searches the list from index `start` to 0. The first time an object `o` is encountered so that `test(o)` is true, the index of `o` is returned. If `start` is omitted, it defaults to the length of the list.
  int lastIndexWhere(bool test( E element ), [ int? start ]);

  /// The number of objects in this list.
  ///
  /// The valid indices for a list are `0` through `length - 1`.
  int length;

  /// Returns the concatenation of this list and `other`.
  ///
  /// Returns a new list containing the elements of this list followed by the elements of `other`.
  List<E> operator +(List<E> other);

  /// Whether this list is equal to `other`.
  ///
  /// Lists are, by default, only equal to themselves. Even if `other` is also a list, the equality comparison does not compare the elements of the two lists.
  bool operator ==(Object other);

  /// The object at the given `index` in the list.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  E operator [](int index);

  /// Sets the value at the given `index` in the list to `value`.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  void operator []=(int index, E value);

  /// Removes the first occurrence of `value` from this list.
  ///
  /// Returns true if `value` was in the list, false otherwise. The list must be growable.
  bool remove(Object? value);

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
  void replaceRange(int start, int end, Iterable<E> replacements);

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

  /// Sorts this list according to the order specified by the `compare` function.
  ///
  /// The `compare` function must act as a Comparator.
  void sort([ int compare( E a, E b )? ]);

  /// Returns a new list containing the elements between `start` and `end`.
  ///
  /// The new list is a `List<E>` containing the elements of this list at positions greater than or equal to `start` and less than `end` in the same order as they occur in this list.
  List<E> sublist(int start, [ int? end ]);

  /// Write the elements of an iterable into a list.
  ///
  /// This is a utility function that can be used to implement methods like setAll.
  static void writeIterable<T>(List<T> target, int at, Iterable<T> source);

}
