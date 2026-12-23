import 'dart:ffi';

/// Represents a native signed 64 bit integer in C.
///
/// Int64 is not constructible in the Dart code and serves purely as marker in type signatures.
class Int64 implements SizedNativeType {

  /// Declared by `dart:ffi`. Use `Int64();` on `Int64`.
  Int64();

}
