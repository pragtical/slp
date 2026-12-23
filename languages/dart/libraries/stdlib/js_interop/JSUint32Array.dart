import 'dart:js_interop';

/// A JavaScript `Uint32Array`.
extension type JSUint32Array {

  /// Creates a JavaScript `Uint32Array` with `buffer` as its backing storage, offset by `byteOffset` bytes, of size `length`.
  ///
  /// If no `buffer` is provided, creates an empty `Uint32Array`.
  JSUint32Array([ JSArrayBuffer buffer, int byteOffset, int length ]);

  /// Creates a JavaScript `Uint32Array` of size `length` whose elements are initialized to 0.
  JSUint32Array.withLength(int length);

}
