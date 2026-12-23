import 'dart:js';

/// A proxy on a JavaScript Function object.
class JsFunction extends JsObject {

  /// Returns a JsFunction that captures its 'this' binding and calls `f` with the value of JavaScript `this` passed as the first argument.
  JsFunction.withThis(Function f);

  /// Invokes the JavaScript function with arguments `args`. If `thisArg` is supplied it is the value of `this` for the invocation.
  dynamic apply(List args, { dynamic thisArg, });

}
