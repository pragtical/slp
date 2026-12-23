import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Double.
extension DoublePointer {

  /// Creates a typed list view backed by memory in the address space.
  ///
  /// The returned view will allow access to the memory range from address to `address + sizeOf<Double>() * length`.
  Float64List asTypedList(int length, { @Since.new('3.1') Pointer<NativeFinalizerFunction>? finalizer, @Since.new('3.1') Pointer<Void>? token, });

  /// Pointer arithmetic (takes element size into account).
  Pointer<Double> elementAt(int index);

  /// A pointer to the `offset`th Double after this one.
  ///
  /// Returns a pointer to the Double whose address is `offset` times the size of `Double` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Double>()`.
  Pointer<Double> operator +(int offset);

  /// A pointer to the `offset`th Double before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Double> operator -(int offset);

  /// The double at `address + sizeOf<Double>() * index`.
  ///
  /// The address must be 8-byte aligned.
  double operator [](int index);

  /// The double at `address + sizeOf<Double>() * index`.
  ///
  /// The address must be 8-byte aligned.
  void operator []=(int index, double value);

  /// The double at address.
  ///
  /// The address must be 8-byte aligned.
  double value;

}
