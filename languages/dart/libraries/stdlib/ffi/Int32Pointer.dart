import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Int32.
extension Int32Pointer {

  /// Creates a typed list view backed by memory in the address space.
  ///
  /// The returned view will allow access to the memory range from address to `address + sizeOf<Int32>() * length`.
  Int32List asTypedList(int length, { @Since.new('3.1') Pointer<NativeFinalizerFunction>? finalizer, @Since.new('3.1') Pointer<Void>? token, });

  /// Pointer arithmetic (takes element size into account).
  Pointer<Int32> elementAt(int index);

  /// A pointer to the `offset`th Int32 after this one.
  ///
  /// Returns a pointer to the Int32 whose address is `offset` times the size of `Int32` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Int32>()`.
  Pointer<Int32> operator +(int offset);

  /// A pointer to the `offset`th Int32 before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Int32> operator -(int offset);

  /// The 32-bit two's complement integer at `address + sizeOf<Int32>() * index`.
  ///
  /// A Dart integer is truncated to 32 bits (as if by `.toSigned(32)`) before being stored, and the 32-bit value is sign-extended when it is loaded.
  int operator [](int index);

  /// The 32-bit two's complement integer at `address + sizeOf<Int32>() * index`.
  ///
  /// A Dart integer is truncated to 32 bits (as if by `.toSigned(32)`) before being stored, and the 32-bit value is sign-extended when it is loaded.
  void operator []=(int index, int value);

  /// The 32-bit two's complement integer at address.
  ///
  /// A Dart integer is truncated to 32 bits (as if by `.toSigned(32)`) before being stored, and the 32-bit value is sign-extended when it is loaded.
  int value;

}
