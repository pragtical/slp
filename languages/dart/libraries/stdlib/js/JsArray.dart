import 'dart:js';

/// A List that proxies a JavaScript array.
class JsArray extends JsObject {

  /// Creates a new JavaScript array and initializes it to the contents of `other`.
  JsArray.from(Iterable<E> other);

  /// Creates an empty JavaScript array.
  JsArray();

  /// Adds `value` to the end of this list, extending the length by one.
  ///
  /// The list must be growable.
  void add(E value);

  /// Appends all objects of `iterable` to the end of this list.
  ///
  /// Extends the length of the list by the number of objects in `iterable`. The list must be growable.
  void addAll(Iterable<E> iterable);

  /// Inserts `element` at position `index` in this list.
  ///
  /// This increases the length of the list by one and shifts all objects at or after the index towards the end of the list.
  void insert(int index, E element);

  /// The number of objects in this list.
  ///
  /// The valid indices for a list are `0` through `length - 1`.
  int length;

  /// Returns the value associated with `property` from the proxied JavaScript object.
  ///
  /// The type of `property` must be either String or num.
  E operator [](Object index);

  /// Declared by `dart:js`. Use `void operator []=(Object index, E value);` on `JsArray`.
  void operator []=(Object index, E value);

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

  /// Writes some elements of `iterable` into a range of this list.
  ///
  /// Copies the objects of `iterable`, skipping `skipCount` objects first, into the range from `start`, inclusive, to `end`, exclusive, of this list.
  void setRange(int start, int end, Iterable<E> iterable, [ int skipCount = 0, ]);

  /// Sorts this list according to the order specified by the `compare` function.
  ///
  /// The `compare` function must act as a Comparator.
  void sort([ int compare( E a, E b )? ]);

}
