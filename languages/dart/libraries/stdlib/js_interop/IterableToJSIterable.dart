import 'dart:js_interop';

/// Conversion from Iterable to JSIterable.
extension IterableToJSIterable {

  /// A JSIterable wrapper that proxies to the Dart iterable API.
  JSIterable<T> toJSIterable;

}
