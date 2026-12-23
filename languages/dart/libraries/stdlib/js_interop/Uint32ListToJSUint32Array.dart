import 'dart:js_interop';

/// Conversions from Uint32List to JSUint32Array.
extension Uint32ListToJSUint32Array {

  /// Converts this Uint32List to a JSUint32Array by either casting, unwrapping, or cloning the Uint32List.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSUint32Array toJS;

}
