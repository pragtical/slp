import 'dart:js_interop';

/// A JavaScript `Promise` or a promise-like object.
///
/// Because JSPromise is an extension type, `T` is only a static guarantee and the JSPromise may not actually resolve to a value that is guaranteed to be of type `T` at runtime.
extension type JSPromise {

  /// Declared by `dart:js_interop`. Use `JSPromise(JSFunction<Function> executor);` on `JSPromise`.
  JSPromise(JSFunction<Function> executor);

  /// Returns a promise that rejects with `reason`.
  static JSPromise<Null> reject(JSAny reason);

  /// Returns a promise that resolves to `value`.
  ///
  /// Throws an ArgumentError if `value` is already a JSPromise.
  static JSPromise<T> resolve<T extends JSAny?>(T value);

}
