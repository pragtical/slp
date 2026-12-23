import 'dart:html';

/// Use `Platform` from `dart:html` as a class type.
class Platform {

  /// Declared by `dart:html`. Use `Platform();` on `Platform`.
  Platform();

  /// Returns true if SIMD types in dart:typed_data types are supported on this browser. If false, using these types will generate a runtime error.
  bool supportsSimd;

  /// Returns true if dart:typed_data types are supported on this browser. If false, using these types will generate a runtime error.
  bool supportsTypedData;

}
