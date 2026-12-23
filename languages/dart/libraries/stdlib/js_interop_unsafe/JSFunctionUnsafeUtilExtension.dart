import 'dart:js_interop_unsafe';

/// Utility methods to call JSFunctions as constructors.
extension JSFunctionUnsafeUtilExtension {

  /// Calls this JSFunction as a constructor with up to four arguments.
  ///
  /// Returns the constructed object, which must be an `R`.
  R callAsConstructor<R>([ JSAny? arg1, JSAny? arg2, JSAny? arg3, JSAny? arg4, ]);

  /// Calls this JSFunction as a constructor with a variable number of arguments.
  ///
  /// Returns the constructed JSObject, which must be an `R`.
  R callAsConstructorVarArgs<R extends JSObject>([ List<JSAny?>? arguments ]);

}
