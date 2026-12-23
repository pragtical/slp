import 'dart:js_interop';

/// Conversions from FutureOr with a non-nullable value to JSAny.
extension FutureOrToJSAny {

  /// Converts this value to a JSPromise or a synchronous value.
  ///
  /// If this is a Future, it's converted to a JSPromise. Otherwise, it returns this as-is.
  JSAny toJSPromiseOrValue;

}
