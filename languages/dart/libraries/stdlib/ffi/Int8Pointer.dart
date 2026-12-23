import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Int8.
extension Int8Pointer {

  /// Creates a typed list view backed by memory in the address space.
  ///
  /// The returned view will allow access to the memory range from address to `address + sizeOf<Int8>() * length`.
  Int8List asTypedList(int length, { @Since.new('3.1') Pointer<NativeFinalizerFunction>? finalizer, @Since.new('3.1') Pointer<Void>? token, });

  /// Pointer arithmetic (takes element size into account).
  Pointer<Int8> elementAt(int index);

  /// A pointer to the `offset`th Int8 after this one.
  ///
  /// Returns a pointer to the Int8 whose address is `offset` times the size of `Int8` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Int8>()`.
  Pointer<Int8> operator +(int offset);

  /// A pointer to the `offset`th Int8 before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Int8> operator -(int offset);

  /// The 8-bit two's complement integer at `address + sizeOf<Int8>() * index`.
  ///
  /// A Dart integer is truncated to 8 bits (as if by `.toSigned(8)`) before being stored, and the 8-bit value is sign-extended when it is loaded.
  int operator [](int index);

  /// The 8-bit two's complement integer at `address + sizeOf<Int8>() * index`.
  ///
  /// A Dart integer is truncated to 8 bits (as if by `.toSigned(8)`) before being stored, and the 8-bit value is sign-extended when it is loaded.
  void operator []=(int index, int value);

  /// The 8-bit two's complement integer at address.
  ///
  /// A Dart integer is truncated to 8 bits (as if by `.toSigned(8)`) before being stored, and the 8-bit value is sign-extended when it is loaded.
  int value;

}
