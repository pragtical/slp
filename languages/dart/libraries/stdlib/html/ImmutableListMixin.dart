import 'dart:html';

/// Use `ImmutableListMixin` from `dart:html` as a class type.
class ImmutableListMixin implements List {

  /// Declared by `dart:html`. Use `ImmutableListMixin();` on `ImmutableListMixin`.
  ImmutableListMixin();

  /// Adds `value` to the end of this list, extending the length by one.
  ///
  /// The list must be growable.
  void add(E value);

  /// Appends all objects of `iterable` to the end of this list.
  ///
  /// Extends the length of the list by the number of objects in `iterable`. The list must be growable.
  void addAll(Iterable<E> iterable);

  /// Overwrites a range of elements with `fillValue`.
  ///
  /// Sets the positions greater than or equal to `start` and less than `end`, to `fillValue`.
  void fillRange(int start, int end, [ E? fillValue ]);

  /// Inserts `element` at position `index` in this list.
  ///
  /// This increases the length of the list by one and shifts all objects at or after the index towards the end of the list.
  void insert(int index, E element);

  /// Inserts all objects of `iterable` at position `index` in this list.
  ///
  /// This increases the length of the list by the length of `iterable` and shifts all later objects towards the end of the list.
  void insertAll(int index, Iterable<E> iterable);

  /// A new `Iterator` that allows iterating the elements of this `Iterable`.
  ///
  /// Iterable classes may specify the iteration order of their elements (for example List always iterate in index order), or they may leave it unspecified (for example a hash-based Set may iterate in any order).
  Iterator<E> iterator;

  /// Removes the first occurrence of `value` from this list.
  ///
  /// Returns true if `value` was in the list, false otherwise. The list must be growable.
  bool remove(Object? object);

  /// Removes the object at position `index` from this list.
  ///
  /// This method reduces the length of `this` by one and moves all later objects down by one position.
  E removeAt(int pos);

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
  void replaceRange(int start, int end, Iterable<E> iterable);

  /// Removes all objects from this list that fail to satisfy `test`.
  ///
  /// An object `o` satisfies `test` if `test(o)` is true.
  void retainWhere(bool test( E element ));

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

}
