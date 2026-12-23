import 'dart:js_interop';

/// A JavaScript `Uint8ClampedArray`.
extension type JSUint8ClampedArray {

  /// Creates a JavaScript `Uint8ClampedArray` with `buffer` as its backing storage, offset by `byteOffset` bytes, of size `length`.
  ///
  /// If no `buffer` is provided, creates an empty `Uint8ClampedArray`.
  JSUint8ClampedArray([ JSArrayBuffer buffer, int byteOffset, int length ]);

  /// Creates a JavaScript `Uint8ClampedArray` of size `length` whose elements are initialized to 0.
  JSUint8ClampedArray.withLength(int length);

}
