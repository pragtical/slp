import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Bool.
extension BoolPointer {

  /// Pointer arithmetic (takes element size into account).
  Pointer<Bool> elementAt(int index);

  /// A pointer to the `offset`th Bool after this one.
  ///
  /// Returns a pointer to the Bool whose address is `offset` times the size of `Bool` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Bool>()`.
  Pointer<Bool> operator +(int offset);

  /// A pointer to the `offset`th Bool before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Bool> operator -(int offset);

  /// The bool at `address + sizeOf<Bool>() * index`.
  bool operator [](int index);

  /// The bool at `address + sizeOf<Bool>() * index`.
  void operator []=(int index, bool value);

  /// The bool at address.
  bool value;

}
