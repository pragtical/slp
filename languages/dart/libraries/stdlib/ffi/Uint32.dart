import 'dart:ffi';

/// Represents a native unsigned 32 bit integer in C.
///
/// Uint32 is not constructible in the Dart code and serves purely as marker in type signatures.
class Uint32 implements SizedNativeType {

  /// Declared by `dart:ffi`. Use `Uint32();` on `Uint32`.
  Uint32();

}
