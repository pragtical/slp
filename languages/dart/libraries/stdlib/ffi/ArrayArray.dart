import 'dart:ffi';

/// Bounds checking indexing methods on Arrays of Array.
extension ArrayArray {

  /// A list view of the bytes of this array.
  ///
  /// Has the same length and elements (as accessed using the index operator) as this array, and writes to either the list or this arrary are visible in both.
  List<Array<T>> elements;

  /// Declared by `dart:ffi`. Use `Array<T> operator [](int index);` on `ArrayArray`.
  Array<T> operator [](int index);

  /// Declared by `dart:ffi`. Use `void operator []=(int index, Array<T> value);` on `ArrayArray`.
  void operator []=(int index, Array<T> value);

}
