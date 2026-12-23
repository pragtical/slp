import 'dart:js_interop';

/// The synchronous JS iterator protocol.
///
/// This is the minimal interface that JS iterators are allowed to implement in order to work with core library APIs and language features like `for`/`of`.
extension type JSIteratorProtocol {

  /// See `next()`.
  JSIteratorResult<T> next([ JSAny? yieldValue ]);

  /// See `return()`.
  ///
  /// This is a nullable getter because not all iterators support this method.
  JSIteratorResult<T> Function([T? value])? returnValue;

  /// See `throw()`.
  ///
  /// This is a nullable getter because not all iterators support this method.
  JSIteratorResult<T> Function([JSAny? error])? throwError;

}
