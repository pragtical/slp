/// Foreign Function Interface for interoperability with the C programming language.
///
/// For further details, please see: https://dart.dev/server/c-interop.
library ffi;

import 'dart:ffi';

/// Declared by `dart:ffi`. Use `typedef Dart_NativeMessageHandler = Void Function(Int64, Pointer<Dart_CObject>);`.
typedef Dart_NativeMessageHandler = Void Function(Int64, Pointer<Dart_CObject>);

/// The native function type for NativeFinalizers.
///
/// A NativeFinalizer's `callback` should have the C `void nativeFinalizer(void* token)` type.
typedef NativeFinalizerFunction = NativeFunction<Void Function(Pointer<Void> token)>;

/// Represents a pointer into the native C memory corresponding to 'NULL', e.g. a pointer with address 0.
Pointer<Never> nullptr;

/// Number of bytes used by native type T.
///
/// Includes padding and alignment of structs.
int sizeOf<T extends SizedNativeType>();
