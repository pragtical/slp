import 'dart:js_interop';

/// The synchronous JS iterable protocol.
///
/// This interface is the minimal protocol necessary to interact with JS features like `for`/`of`. All JS standard library types that implement the JS iterable protocol implement JSIterable as well, whose iterator is a JSIterator with more utility methods than JSIteratorProtocol.
extension type JSIterableProtocol {

  /// See `[Symbol.iterator]()`.
  JSIteratorProtocol<T> iterator;

}
