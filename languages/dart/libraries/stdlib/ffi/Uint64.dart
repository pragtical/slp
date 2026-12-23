import 'dart:ffi';

/// Represents a native unsigned 64 bit integer in C.
///
/// Uint64 is not constructible in the Dart code and serves purely as marker in type signatures.
class Uint64 implements SizedNativeType {

  /// Declared by `dart:ffi`. Use `Uint64();` on `Uint64`.
  Uint64();

}
