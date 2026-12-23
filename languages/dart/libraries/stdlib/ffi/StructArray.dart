import 'dart:ffi';

/// Bounds checking indexing methods on Arrays of Struct.
extension StructArray {

  /// A list view of the bytes of this array.
  ///
  /// Has the same length and elements (as accessed using the index operator) as this array.
  List<T> elements;

  /// This extension method must be invoked on a receiver of type `Pointer<T>` where `T` is a compile-time constant type.
  T operator [](int index);

}
