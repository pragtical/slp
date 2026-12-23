import 'dart:js_interop';

/// A JavaScript `Int8Array`.
extension type JSInt8Array {

  /// Creates a JavaScript `Int8Array` with `buffer` as its backing storage, offset by `byteOffset` bytes, of size `length`.
  ///
  /// If no `buffer` is provided, creates an empty `Int8Array`.
  JSInt8Array([ JSArrayBuffer buffer, int byteOffset, int length ]);

  /// Creates a JavaScript `Int8Array` of size `length` whose elements are initialized to 0.
  JSInt8Array.withLength(int length);

}
