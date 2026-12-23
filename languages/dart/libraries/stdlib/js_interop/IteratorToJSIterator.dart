import 'dart:js_interop';

/// Conversion from Iterator to JSIterator.
extension IteratorToJSIterator {

  /// A JSIterator wrapper that proxies to the Dart iterator API.
  JSIterator<T> toJSIterator;

}
