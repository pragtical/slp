import 'dart:ffi';

/// Extension on Pointer specialized for the type argument Struct.
extension StructPointer {

  /// Pointer arithmetic (takes element size into account)
  Pointer<T> elementAt(int index);

  /// A pointer to the `offset`th `T` after this one.
  ///
  /// Returns a pointer to the `T` whose address is `offset` times the size of `T` after the address of this pointer. That is `(this + offset).address == this.address + offset * sizeOf<T>()`.
  Pointer<T> operator +(int offset);

  /// A pointer to the `offset`th `T` before this one.
  ///
  /// Equivalent to `this + (-offset)`.
  Pointer<T> operator -(int offset);

  /// Creates a reference to access the fields of this struct backed by native memory at `address + sizeOf<T>() * index`.
  ///
  /// The address must be aligned according to the struct alignment rules of the platform.
  T operator [](int index);

  /// Copies the `value` struct into native memory, starting at `address * sizeOf<T>() * index`.
  ///
  /// This extension method must be invoked on a receiver of type `Pointer<T>` where `T` is a compile-time constant type.
  void operator []=(int index, T value);

  /// A Dart view of the struct referenced by this pointer.
  ///
  /// Reading ref creates a reference accessing the fields of this struct backed by native memory at address. The address must be aligned according to the struct alignment rules of the platform.
  T ref;

  /// A Dart view of the struct referenced by this pointer.
  ///
  /// Creates a reference accessing the fields of this struct backed by native memory at address. The address must be aligned according to the struct alignment rules of the platform.
  T refWithFinalizer(Pointer<NativeFinalizerFunction> finalizer, { Pointer<Void>? token, });

}
