import 'dart:js_interop';

/// Common utility functions for `Object?`s.
extension NullableObjectUtilExtension {

  /// Whether this `Object?` is an instance of the JavaScript type that is declared by `T`.
  ///
  /// The result of this function tells you if you can safely cast to `T`. Because of runtime type differences across platforms, do not expect that that this function returns the same value for the same type on every platform e.g. `0.isA()`.
  bool isA<T extends JSAny?>();

  /// Converts a Dart JSON-like object to the JavaScript equivalent if possible.
  ///
  /// Effectively the inverse of JSAnyUtilityExtension.dartify, jsify takes a Dart JSON-like object and recursively converts it to a JavaScript value, doing the following:
  JSAny? jsify();

}
