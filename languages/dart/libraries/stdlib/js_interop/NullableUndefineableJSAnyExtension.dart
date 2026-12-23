import 'dart:js_interop';

/// Helper members to determine if a value is JavaScript `undefined` or `null`.
///
/// The members within these extensions may throw depending on the platform. Do not rely on them to be platform-consistent.
extension NullableUndefineableJSAnyExtension {

  /// Declared by `dart:js_interop`. Use `bool isDefinedAndNotNull;` on `NullableUndefineableJSAnyExtension`.
  bool isDefinedAndNotNull;

  /// Whether this value corresponds to JavaScript `null`.
  ///
  /// Currently, there is no way to distinguish between JavaScript `undefined` and JavaScript `null` when compiling to Wasm. Therefore, this getter should only be used for code that compiles to JavaScript and will throw when compiling to Wasm.
  bool isNull;

  /// Whether this value corresponds to JavaScript `undefined`.
  ///
  /// Currently, there is no way to distinguish between JavaScript `undefined` and JavaScript `null` when compiling to Wasm. Therefore, this getter should only be used for code that compiles to JavaScript and will throw when compiling to Wasm.
  bool isUndefined;

  /// Declared by `dart:js_interop`. Use `bool isUndefinedOrNull;` on `NullableUndefineableJSAnyExtension`.
  bool isUndefinedOrNull;

}
