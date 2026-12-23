import 'dart:js_interop';

/// A JavaScript `Uint16Array`.
extension type JSUint16Array {

  /// Creates a JavaScript `Uint16Array` with `buffer` as its backing storage, offset by `byteOffset` bytes, of size `length`.
  ///
  /// If no `buffer` is provided, creates an empty `Uint16Array`.
  JSUint16Array([ JSArrayBuffer buffer, int byteOffset, int length ]);

  /// Creates a JavaScript `Uint16Array` of size `length` whose elements are initialized to 0.
  JSUint16Array.withLength(int length);

}
