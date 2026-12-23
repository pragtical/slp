import 'dart:ffi';

/// Represents a native unsigned 8 bit integer in C.
///
/// Uint8 is not constructible in the Dart code and serves purely as marker in type signatures.
class Uint8 implements SizedNativeType {

  /// Declared by `dart:ffi`. Use `Uint8();` on `Uint8`.
  Uint8();

}
