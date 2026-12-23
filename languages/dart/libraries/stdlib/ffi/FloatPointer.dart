import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Float.
extension FloatPointer {

  /// Creates a typed list view backed by memory in the address space.
  ///
  /// The returned view will allow access to the memory range from address to `address + sizeOf<Float>() * length`.
  Float32List asTypedList(int length, { @Since.new('3.1') Pointer<NativeFinalizerFunction>? finalizer, @Since.new('3.1') Pointer<Void>? token, });

  /// Pointer arithmetic (takes element size into account).
  Pointer<Float> elementAt(int index);

  /// A pointer to the `offset`th Float after this one.
  ///
  /// Returns a pointer to the Float whose address is `offset` times the size of `Float` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Float>()`.
  Pointer<Float> operator +(int offset);

  /// A pointer to the `offset`th Float before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Float> operator -(int offset);

  /// The float at `address + sizeOf<Float>() * index`.
  ///
  /// A Dart double loses precision before being stored, and the float value is converted to a double when it is loaded.
  double operator [](int index);

  /// The float at `address + sizeOf<Float>() * index`.
  ///
  /// A Dart double loses precision before being stored, and the float value is converted to a double when it is loaded.
  void operator []=(int index, double value);

  /// The float at address.
  ///
  /// A Dart double loses precision before being stored, and the float value is converted to a double when it is loaded.
  double value;

}
