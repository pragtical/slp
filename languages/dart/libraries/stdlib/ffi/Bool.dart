import 'dart:ffi';

/// Represents a native bool in C.
///
/// Bool is not constructible in the Dart code and serves purely as marker in type signatures.
class Bool implements SizedNativeType {

  /// Declared by `dart:ffi`. Use `Bool();` on `Bool`.
  Bool();

}
