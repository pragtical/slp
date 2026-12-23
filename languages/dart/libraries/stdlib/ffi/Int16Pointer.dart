import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Int16.
extension Int16Pointer {

  /// Creates a typed list view backed by memory in the address space.
  ///
  /// The returned view will allow access to the memory range from address to `address + sizeOf<Int16>() * length`.
  Int16List asTypedList(int length, { @Since.new('3.1') Pointer<NativeFinalizerFunction>? finalizer, @Since.new('3.1') Pointer<Void>? token, });

  /// Pointer arithmetic (takes element size into account).
  Pointer<Int16> elementAt(int index);

  /// A pointer to the `offset`th Int16 after this one.
  ///
  /// Returns a pointer to the Int16 whose address is `offset` times the size of `Int16` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Int16>()`.
  Pointer<Int16> operator +(int offset);

  /// A pointer to the `offset`th Int16 before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Int16> operator -(int offset);

  /// The 16-bit two's complement integer at `address + sizeOf<Int16>() * index`.
  ///
  /// A Dart integer is truncated to 16 bits (as if by `.toSigned(16)`) before being stored, and the 16-bit value is sign-extended when it is loaded.
  int operator [](int index);

  /// The 16-bit two's complement integer at `address + sizeOf<Int16>() * index`.
  ///
  /// A Dart integer is truncated to 16 bits (as if by `.toSigned(16)`) before being stored, and the 16-bit value is sign-extended when it is loaded.
  void operator []=(int index, int value);

  /// The 16-bit two's complement integer at address.
  ///
  /// A Dart integer is truncated to 16 bits (as if by `.toSigned(16)`) before being stored, and the 16-bit value is sign-extended when it is loaded.
  int value;

}
