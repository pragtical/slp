import 'dart:svg';

/// Use `NumberList` from `dart:svg` as a class type.
class NumberList implements List {

  /// Declared by `dart:svg`. Use `Number appendItem(Number newItem);` on `NumberList`.
  Number appendItem(Number newItem);

  /// Removes all objects from this list; the length of the list becomes zero.
  ///
  /// The list must be growable.
  void clear();

  /// Returns the `index`th element.
  ///
  /// The `index` must be non-negative and less than length. Index zero represents the first element (so `iterable.elementAt(0)` is equivalent to `iterable.first`).
  Number elementAt(int index);

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  Number first;

  /// Declared by `dart:svg`. Use `Number getItem(int index);` on `NumberList`.
  Number getItem(int index);

  /// Declared by `dart:svg`. Use `Number initialize(Number newItem);` on `NumberList`.
  Number initialize(Number newItem);

  /// Declared by `dart:svg`. Use `Number insertItemBefore(Number newItem, int index);` on `NumberList`.
  Number insertItemBefore(Number newItem, int index);

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  Number last;

  /// The number of objects in this list.
  ///
  /// The valid indices for a list are `0` through `length - 1`.
  int length;

  /// Declared by `dart:svg`. Use `int? numberOfItems;` on `NumberList`.
  int? numberOfItems;

  /// The object at the given `index` in the list.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  Number operator [](int index);

  /// Sets the value at the given `index` in the list to `value`.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  void operator []=(int index, Number value);

  /// Declared by `dart:svg`. Use `Number removeItem(int index);` on `NumberList`.
  Number removeItem(int index);

  /// Declared by `dart:svg`. Use `Number replaceItem(Number newItem, int index);` on `NumberList`.
  Number replaceItem(Number newItem, int index);

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  Number single;

}
