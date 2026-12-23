import 'dart:js_interop';

/// Conversion from Function to a JSFunction that takes any number of arguments as an array.
extension FunctionToJSExportedDartFunctionVarArgs {

  /// Converts this Function to a JSFunction that passes all of its arguments as a List to this function.
  ///
  /// This is less efficient than FunctionToJSExportedDartFunction.toJS, and should only be used when var args specifically are necessary.
  JSExportedDartFunction<R Function(JSArray<E>)> toJSVarArgs;

}
