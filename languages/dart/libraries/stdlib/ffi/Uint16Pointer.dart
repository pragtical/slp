import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Uint16.
extension Uint16Pointer {

  /// Creates a typed list view backed by memory in the address space.
  ///
  /// The returned view will allow access to the memory range from address to `address + sizeOf<Uint16>() * length`.
  Uint16List asTypedList(int length, { @Since.new('3.1') Pointer<NativeFinalizerFunction>? finalizer, @Since.new('3.1') Pointer<Void>? token, });

  /// Pointer arithmetic (takes element size into account).
  Pointer<Uint16> elementAt(int index);

  /// A pointer to the `offset`th Uint16 after this one.
  ///
  /// Returns a pointer to the Uint16 whose address is `offset` times the size of `Uint16` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Uint16>()`.
  Pointer<Uint16> operator +(int offset);

  /// A pointer to the `offset`th Uint16 before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Uint16> operator -(int offset);

  /// The 16-bit unsigned integer at `address + sizeOf<Uint16>() * index`.
  ///
  /// A Dart integer is truncated to 16 bits (as if by `.toUnsigned(16)`) before being stored, and the 16-bit value is zero-extended when it is loaded.
  int operator [](int index);

  /// The 16-bit unsigned integer at `address + sizeOf<Uint16>() * index`.
  ///
  /// A Dart integer is truncated to 16 bits (as if by `.toUnsigned(16)`) before being stored, and the 16-bit value is zero-extended when it is loaded.
  void operator []=(int index, int value);

  /// The 16-bit unsigned integer at address.
  ///
  /// A Dart integer is truncated to 16 bits (as if by `.toUnsigned(16)`) before being stored, and the 16-bit value is zero-extended when it is loaded.
  int value;

}
