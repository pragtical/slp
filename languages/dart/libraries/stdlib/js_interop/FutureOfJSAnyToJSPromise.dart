import 'dart:js_interop';

/// Conversions from Future to JSPromise where the Future returns a value.
extension FutureOfJSAnyToJSPromise {

  /// A JSPromise that either resolves with the result of the completed Future or rejects with its error if it is a JS value and otherwise rejects with a JS `Error` that wraps its Dart error value.
  ///
  /// The rejected object contains the original error as a JSBoxedDartObject in the property `error` and the original stack trace as a String in the property `stack`.
  JSPromise<T> toJS;

}
