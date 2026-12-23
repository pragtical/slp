import 'dart:js_interop';

/// Conversions from Future to JSPromise where the Future does not return a value.
extension FutureOfVoidToJSPromise {

  /// A JSPromise that either resolves once this Future completes or rejects with an object that contains its error.
  ///
  /// The rejected object contains the original error as a JSBoxedDartObject in the property `error` and the original stack trace as a String in the property `stack`.
  JSPromise<JSAny?> toJS;

}
