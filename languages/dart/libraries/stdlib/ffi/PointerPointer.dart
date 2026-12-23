import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Pointer.
extension PointerPointer {

  /// Pointer arithmetic (takes element size into account).
  Pointer<Pointer<T>> elementAt(int index);

  /// A pointer to the `offset`th Pointer<T> after this one.
  ///
  /// Returns a pointer to the Pointer<T> whose address is `offset` times the size of `Pointer<T>` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<Pointer<T>>()`.
  Pointer<Pointer<T>> operator +(int offset);

  /// A pointer to the `offset`th Pointer<T> before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<Pointer<T>> operator -(int offset);

  /// Load a Dart value from this location offset by `index`.
  ///
  /// A Pointer is unboxed before being stored (as if by `.address`), and the pointer is boxed (as if by `Pointer.fromAddress`) when loaded.
  Pointer<T> operator [](int index);

  /// Store a Dart value into this location offset by `index`.
  ///
  /// A Pointer is unboxed before being stored (as if by `.address`), and the pointer is boxed (as if by Pointer.fromAddress) when loaded.
  void operator []=(int index, Pointer<T> value);

  /// The pointer at address.
  ///
  /// A Pointer is unboxed before being stored (as if by `.address`), and the pointer is boxed (as if by `Pointer.fromAddress`) when loaded.
  Pointer<T> value;

}
