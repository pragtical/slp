import 'dart:js_interop';

/// A JavaScript `Float64Array`.
extension type JSFloat64Array {

  /// Creates a JavaScript `Float64Array` with `buffer` as its backing storage, offset by `byteOffset` bytes, of size `length`.
  ///
  /// If no `buffer` is provided, creates an empty `Float64Array`.
  JSFloat64Array([ JSArrayBuffer buffer, int byteOffset, int length ]);

  /// Creates a JavaScript `Float64Array` of size `length` whose elements are initialized to 0.
  JSFloat64Array.withLength(int length);

}
