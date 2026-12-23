import 'dart:js_interop';

/// A synchronous JS `IteratorResult`.
extension type JSIteratorResult {

  /// Creates a result that indicates the end of iteration.
  ///
  /// The value is the "return value" of the iterator. For example, generator functions use this to represent the return value of the generator function.
  JSIteratorResult.done([ T? returnValue ]);

  /// Creates a result that indicates the iterator is emitting a value and is not yet finished.
  JSIteratorResult.value(T value);

  /// See `done`.
  bool isDone;

  /// See `value`.
  T? value;

}
