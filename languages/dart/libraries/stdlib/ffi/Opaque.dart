import 'dart:ffi';

/// Opaque's subtypes represent opaque types in C.
///
/// Opaque's subtypes are not constructible in the Dart code and serve purely as markers in type signatures.
class Opaque implements NativeType {

  /// Declared by `dart:ffi`. Use `Opaque();` on `Opaque`.
  Opaque();

}
