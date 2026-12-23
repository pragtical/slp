import 'dart:js_interop';

/// Conversions from Uint8List to JSUint8Array.
extension Uint8ListToJSUint8Array {

  /// Converts this Uint8List to a JSUint8Array by either casting, unwrapping, or cloning the Uint8List.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSUint8Array toJS;

}
