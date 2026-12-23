import 'dart:js_interop';

/// Conversions from Uint16List to JSUint16Array.
extension Uint16ListToJSUint16Array {

  /// Converts this Uint16List to a JSUint16Array by either casting, unwrapping, or cloning the Uint16List.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSUint16Array toJS;

}
