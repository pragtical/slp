import 'dart:js_interop';

/// Utility extensions for JSFunction.
extension JSFunctionUtilExtension {

  /// Call this JSFunction using the JavaScript `.call` syntax and returns the result.
  ///
  /// Takes at most 4 args for consistency with other APIs and relative brevity. If more are needed, you can declare your own external member with the same syntax.
  JSAny? callAsFunction([ JSAny? thisArg, JSAny? arg1, JSAny? arg2, JSAny? arg3, JSAny? arg4, ]);

}
