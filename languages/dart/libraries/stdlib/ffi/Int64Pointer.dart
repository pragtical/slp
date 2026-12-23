import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Int64.
extension Int64Pointer {

  /// Creates a typed list view backed by memory in the address space.
  ///
  /// The returned view will allow access to the memory range from address to `address + sizeOf<Int64>() * length`.
  Int64List asTypedList(int length, { @Since.new('3.1') Pointer<NativeFinalizerFunction>? finalizer, @Since.new('3.1') Pointer<Void>? token, });

  /// Pointer arithmetic (takes element size into account).
  Pointer<Int64> elementAt(int index);

  /// A pointer to the `offset`th Int64 after this one.
  ///
  /// Returns a pointer to the Int64 whose address is `offset` times the size of `Int64` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Int64>()`.
  Pointer<Int64> operator +(int offset);

  /// A pointer to the `offset`th Int64 before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Int64> operator -(int offset);

  /// The 64-bit two's complement integer at `address + sizeOf<Int64>() * index`.
  ///
  /// The address must be 8-byte aligned.
  int operator [](int index);

  /// The 64-bit two's complement integer at `address + sizeOf<Int64>() * index`.
  ///
  /// The address must be 8-byte aligned.
  void operator []=(int index, int value);

  /// The 64-bit two's complement integer at address.
  ///
  /// The address must be 8-byte aligned.
  int value;

}
