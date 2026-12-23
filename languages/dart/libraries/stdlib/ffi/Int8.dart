import 'dart:ffi';

/// Represents a native signed 8 bit integer in C.
///
/// Int8 is not constructible in the Dart code and serves purely as marker in type signatures.
class Int8 implements SizedNativeType {

  /// Declared by `dart:ffi`. Use `Int8();` on `Int8`.
  Int8();

}
