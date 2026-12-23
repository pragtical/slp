import 'dart:html';

/// Use `Crypto` from `dart:html` as a class type.
class Crypto {

  /// Declared by `dart:html`. Use `TypedData getRandomValues(TypedData array);` on `Crypto`.
  TypedData getRandomValues(TypedData array);

  /// Declared by `dart:html`. Use `_SubtleCrypto? subtle;` on `Crypto`.
  _SubtleCrypto? subtle;

  /// Checks if this type is supported on the current platform.
  bool supported;

}
