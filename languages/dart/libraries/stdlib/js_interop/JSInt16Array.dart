import 'dart:js_interop';

/// A JavaScript `Int16Array`.
extension type JSInt16Array {

  /// Creates a JavaScript `Int16Array` with `buffer` as its backing storage, offset by `byteOffset` bytes, of size `length`.
  ///
  /// If no `buffer` is provided, creates an empty `Int16Array`.
  JSInt16Array([ JSArrayBuffer buffer, int byteOffset, int length ]);

  /// Creates a JavaScript `Int16Array` of size `length` whose elements are initialized to 0.
  JSInt16Array.withLength(int length);

}
