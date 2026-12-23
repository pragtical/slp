import 'dart:js_interop';

/// Conversions from a value of type `T` to ExternalDartReference.
extension ObjectToExternalDartReference {

  /// An opaque reference to this value of type `T` which can be passed to JavaScript.
  ///
  /// When compiling to JavaScript, a Dart object is a JavaScript object, and therefore this directly returns the Dart object. When compiling to Wasm, an internal Wasm function is used to convert the Dart object to an opaque JavaScript value. If this value is `null`, returns `null`.
  ExternalDartReference<T> toExternalReference;

}
