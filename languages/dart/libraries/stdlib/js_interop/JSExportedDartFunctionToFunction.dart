import 'dart:js_interop';

/// Conversions from `JSExportedDartFunction<T>` to `T`.
extension JSExportedDartFunctionToFunction {

  /// The Dart function that this `JSExportedDartFunction<T>` forwards to.
  ///
  /// Must be a function that was created with FunctionToJSExportedDartFunction.toJS or FunctionToJSExportedDartFunction.toJSCaptureThis.
  T toDart;

}
