import 'dart:js_interop';

/// A JavaScript `DataView`.
extension type JSDataView {

  /// Creates a JavaScript `DataView` with `buffer` as its backing storage, offset by `byteOffset` bytes, of size `byteLength`.
  JSDataView(JSArrayBuffer buffer, [ int byteOffset, int byteLength ]);

}
