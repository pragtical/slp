import 'dart:js_interop';

/// A JavaScript `Float32Array`.
extension type JSFloat32Array {

  /// Creates a JavaScript `Float32Array` with `buffer` as its backing storage, offset by `byteOffset` bytes, of size `length`.
  ///
  /// If no `buffer` is provided, creates an empty `Float32Array`.
  JSFloat32Array([ JSArrayBuffer buffer, int byteOffset, int length ]);

  /// Creates a JavaScript `Float32Array` of size `length` whose elements are initialized to 0.
  JSFloat32Array.withLength(int length);

}
