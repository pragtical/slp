import 'dart:svg';

/// Use `TransformList` from `dart:svg` as a class type.
class TransformList implements List {

  /// Declared by `dart:svg`. Use `Transform appendItem(Transform newItem);` on `TransformList`.
  Transform appendItem(Transform newItem);

  /// Removes all objects from this list; the length of the list becomes zero.
  ///
  /// The list must be growable.
  void clear();

  /// Declared by `dart:svg`. Use `Transform? consolidate();` on `TransformList`.
  Transform? consolidate();

  /// Declared by `dart:svg`. Use `Transform createSvgTransformFromMatrix(Matrix matrix);` on `TransformList`.
  Transform createSvgTransformFromMatrix(Matrix matrix);

  /// Returns the `index`th element.
  ///
  /// The `index` must be non-negative and less than length. Index zero represents the first element (so `iterable.elementAt(0)` is equivalent to `iterable.first`).
  Transform elementAt(int index);

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  Transform first;

  /// Declared by `dart:svg`. Use `Transform getItem(int index);` on `TransformList`.
  Transform getItem(int index);

  /// Declared by `dart:svg`. Use `Transform initialize(Transform newItem);` on `TransformList`.
  Transform initialize(Transform newItem);

  /// Declared by `dart:svg`. Use `Transform insertItemBefore(Transform newItem, int index);` on `TransformList`.
  Transform insertItemBefore(Transform newItem, int index);

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  Transform last;

  /// The number of objects in this list.
  ///
  /// The valid indices for a list are `0` through `length - 1`.
  int length;

  /// Declared by `dart:svg`. Use `int? numberOfItems;` on `TransformList`.
  int? numberOfItems;

  /// The object at the given `index` in the list.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  Transform operator [](int index);

  /// Sets the value at the given `index` in the list to `value`.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  void operator []=(int index, Transform value);

  /// Declared by `dart:svg`. Use `Transform removeItem(int index);` on `TransformList`.
  Transform removeItem(int index);

  /// Declared by `dart:svg`. Use `Transform replaceItem(Transform newItem, int index);` on `TransformList`.
  Transform replaceItem(Transform newItem, int index);

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  Transform single;

}
