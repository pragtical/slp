import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Uint64.
extension Uint64Pointer {

  /// Creates a typed list view backed by memory in the address space.
  ///
  /// The returned view will allow access to the memory range from address to `address + sizeOf<Uint64>() * length`.
  Uint64List asTypedList(int length, { @Since.new('3.1') Pointer<NativeFinalizerFunction>? finalizer, @Since.new('3.1') Pointer<Void>? token, });

  /// Pointer arithmetic (takes element size into account).
  Pointer<Uint64> elementAt(int index);

  /// A pointer to the `offset`th Uint64 after this one.
  ///
  /// Returns a pointer to the Uint64 whose address is `offset` times the size of `Uint64` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Uint64>()`.
  Pointer<Uint64> operator +(int offset);

  /// A pointer to the `offset`th Uint64 before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Uint64> operator -(int offset);

  /// The 64-bit unsigned integer at `address + sizeOf<Uint64>() * index`.
  ///
  /// The address must be 8-byte aligned.
  int operator [](int index);

  /// The 64-bit unsigned integer at `address + sizeOf<Uint64>() * index`.
  ///
  /// The address must be 8-byte aligned.
  void operator []=(int index, int value);

  /// The 64-bit unsigned integer at address.
  ///
  /// The address must be 8-byte aligned.
  int value;

}
