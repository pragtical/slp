import 'dart:ffi';

/// Represents a native 32 bit float in C.
///
/// Float is not constructible in the Dart code and serves purely as marker in type signatures.
class Float implements SizedNativeType {

  /// Declared by `dart:ffi`. Use `Float();` on `Float`.
  Float();

}
