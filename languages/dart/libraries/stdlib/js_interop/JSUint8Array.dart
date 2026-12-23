import 'dart:js_interop';

/// A JavaScript `Uint8Array`.
extension type JSUint8Array {

  /// Creates a JavaScript `Uint8Array` with `buffer` as its backing storage, offset by `byteOffset` bytes, of size `length`.
  ///
  /// If no `buffer` is provided, creates an empty `Uint8Array`.
  JSUint8Array([ JSArrayBuffer buffer, int byteOffset, int length ]);

  /// Creates a JavaScript `Uint8Array` of size `length` whose elements are initialized to 0.
  JSUint8Array.withLength(int length);

}
