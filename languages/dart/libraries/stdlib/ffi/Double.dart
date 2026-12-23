import 'dart:ffi';

/// Represents a native 64 bit double in C.
///
/// Double is not constructible in the Dart code and serves purely as marker in type signatures.
class Double implements SizedNativeType {

  /// Declared by `dart:ffi`. Use `Double();` on `Double`.
  Double();

}
