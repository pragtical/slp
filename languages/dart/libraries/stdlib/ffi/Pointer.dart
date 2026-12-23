import 'dart:ffi';

/// Represents a pointer into the native C memory. Cannot be extended.
class Pointer implements SizedNativeType {

  /// Construction from raw integer.
  Pointer.fromAddress(int ptr);

  /// Access to the raw pointer value. On 32-bit systems, the upper 32-bits of the result are 0.
  int address;

  /// Reinterprets the address of this pointer as the address of a `U`.
  ///
  /// This function is completely unchecked, no attempts are made to validate that the bytes at the address are actually a valid native value of type `U`.
  Pointer<U> cast<U extends NativeType>();

  /// Convert Dart function to a C function pointer, automatically marshalling the arguments and return value
  ///
  /// If an exception is thrown while calling `f()`, the native function will return `exceptionalReturn`, which must be assignable to return type of `f`.
  static Pointer<NativeFunction<T>> fromFunction<T extends Function>(@DartRepresentationOf('T') Function f, [ Object? exceptionalReturn ]);

  /// The hash code for a Pointer only depends on its address.
  int hashCode;

  /// Equality for Pointers only depends on their address.
  bool operator ==(Object other);

}
