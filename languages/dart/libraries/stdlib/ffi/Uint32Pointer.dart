import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Uint32.
extension Uint32Pointer {

  /// Creates a typed list view backed by memory in the address space.
  ///
  /// The returned view will allow access to the memory range from address to `address + sizeOf<Uint32>() * length`.
  Uint32List asTypedList(int length, { @Since.new('3.1') Pointer<NativeFinalizerFunction>? finalizer, @Since.new('3.1') Pointer<Void>? token, });

  /// Pointer arithmetic (takes element size into account).
  Pointer<Uint32> elementAt(int index);

  /// A pointer to the `offset`th Uint32 after this one.
  ///
  /// Returns a pointer to the Uint32 whose address is `offset` times the size of `Uint32` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Uint32>()`.
  Pointer<Uint32> operator +(int offset);

  /// A pointer to the `offset`th Uint32 before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Uint32> operator -(int offset);

  /// The 32-bit unsigned integer at `address + sizeOf<Uint32>() * index`.
  ///
  /// A Dart integer is truncated to 32 bits (as if by `.toUnsigned(32)`) before being stored, and the 32-bit value is zero-extended when it is loaded.
  int operator [](int index);

  /// The 32-bit unsigned integer at `address + sizeOf<Uint32>() * index`.
  ///
  /// A Dart integer is truncated to 32 bits (as if by `.toUnsigned(32)`) before being stored, and the 32-bit value is zero-extended when it is loaded.
  void operator []=(int index, int value);

  /// The 32-bit unsigned integer at address.
  ///
  /// A Dart integer is truncated to 32 bits (as if by `.toUnsigned(32)`) before being stored, and the 32-bit value is zero-extended when it is loaded.
  int value;

}
