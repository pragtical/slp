import 'dart:js_interop';

/// Conversion from Function to a JSFunction that takes the `this` value along with any number of arguments as an array.
extension FunctionToJSExportedDartFunctionCaptureThisVarArgs {

  /// Converts this Function to a JSFunction that passes the `this` value along with all of its arguments as a List to this function.
  ///
  /// This is less efficient than FunctionToJSExportedDartFunction.toJSCaptureThis, and should only be used when var args specifically are necessary.
  JSExportedDartFunction<R Function(T, JSArray<E>)> toJSCaptureThisVarArgs;

}
