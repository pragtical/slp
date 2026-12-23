import 'dart:js_interop';

/// A JavaScript `ArrayBuffer`.
extension type JSArrayBuffer {

  /// Creates a JavaScript `ArrayBuffer` of size `length` using an optional `options` JavaScript object that sets the `maxByteLength`.
  JSArrayBuffer(int length, [ JSObject options ]);

}
