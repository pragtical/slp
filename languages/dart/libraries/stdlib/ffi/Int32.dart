import 'dart:ffi';

/// Represents a native signed 32 bit integer in C.
///
/// Int32 is not constructible in the Dart code and serves purely as marker in type signatures.
class Int32 implements SizedNativeType {

  /// Declared by `dart:ffi`. Use `Int32();` on `Int32`.
  Int32();

}
