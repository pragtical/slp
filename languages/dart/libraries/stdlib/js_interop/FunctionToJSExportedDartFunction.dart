import 'dart:js_interop';

/// Conversions from `T` to `JSExportedDartFunction<T>`.
extension FunctionToJSExportedDartFunction {

  /// A JavaScript function that forwards to the `T`-typed Function.
  ///
  /// If the type argument to a use of this extension could not be determined at compile-time or if that type contains types that are disallowed, the call will fail to compile. See https://dart.dev/interop/js-interop/js-types#requirements-on-external-declarations-and-function-tojs for more details on what types are allowed.
  JSExportedDartFunction<T> toJS;

  /// A JavaScript function that captures the `this` value when called and forwards to the `T`-typed Function.
  ///
  /// Identical to toJS, except the resulting JSExportedDartFunction will pass `this` from JavaScript as the first argument to the converted Function. Any Function that is converted with this member should take in an extra parameter at the beginning of the parameter list to handle the `this` value.
  JSExportedDartFunction<T> toJSCaptureThis;

}
