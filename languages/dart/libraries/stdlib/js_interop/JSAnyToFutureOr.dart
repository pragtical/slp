import 'dart:js_interop';

/// Conversions from JSAny to FutureOr.
extension JSAnyToFutureOr {

  /// If this is a JSPromise, returns it as a Future.
  ///
  /// Otherwise, returns it as-is.
  FutureOr<JSAny?> toDartFutureOr;

}
