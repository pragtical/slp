import 'dart:ffi';

/// Bounds checking indexing methods on Arrays of Double.
extension DoubleArray {

  /// A list view of the bytes of this array.
  ///
  /// Has the same length and elements (as accessed using the index operator) as this array, and writes to either the list or this arrary are visible in both.
  Float64List elements;

  /// Loads a Dart value from this array at `index`.
  ///
  /// This extension method must be invoked on a receiver of type `Array<T>` where `T` is a compile-time constant type.
  double operator [](int index);

  /// Stores a Dart value in this array at `index`.
  ///
  /// This extension method must be invoked on a receiver of type `Array<T>` where `T` is a compile-time constant type.
  void operator []=(int index, double value);

}
