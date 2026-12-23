import 'dart:ffi';

/// Extension on Pointer specialized for the type argument AbiSpecificInteger.
extension AbiSpecificIntegerPointer {

  /// Pointer arithmetic (takes element size into account).
  Pointer<T> elementAt(int index);

  /// A pointer to the `offset`th `T` after this one.
  ///
  /// Returns a pointer to the `T` whose address is `offset` times the size of `T` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<T>()`.
  Pointer<T> operator +(int offset);

  /// A pointer to the `offset`th `T` before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<T> operator -(int offset);

  /// The integer at `address + sizeOf<T>() * index`.
  int operator [](int index);

  /// The integer at `address + sizeOf<T>() * index`.
  void operator []=(int index, int value);

  /// The integer at address.
  int value;

}
