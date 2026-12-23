import 'dart:js_interop';

/// A JavaScript `Int32Array`.
extension type JSInt32Array {

  /// Creates a JavaScript `Int32Array` with `buffer` as its backing storage, offset by `byteOffset` bytes, of size `length`.
  ///
  /// If no `buffer` is provided, creates an empty `Int32Array`.
  JSInt32Array([ JSArrayBuffer buffer, int byteOffset, int length ]);

  /// Creates a JavaScript `Int32Array` of size `length` whose elements are initialized to 0.
  JSInt32Array.withLength(int length);

}
