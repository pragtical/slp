import 'dart:js_interop';

/// A JSIterableProtocol whose iterator is a JSIterator.
///
/// On its own, the synchronous JS iterable protocol provides a JSIteratorProtocol that can only do simple iteration. Many JS iterables provide a JS Iterator (JSIterator) with more utility methods, including all iterables provided by the JS standard library.
extension type JSIterable {

  /// See `[Symbol.iterator]()`.
  JSIterator<T> iterator;

}
