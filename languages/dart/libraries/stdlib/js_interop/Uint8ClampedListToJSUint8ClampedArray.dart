import 'dart:js_interop';

/// Conversions from Uint8ClampedList to JSUint8ClampedArray.
extension Uint8ClampedListToJSUint8ClampedArray {

  /// Converts this Uint8ClampedList to a JSUint8ClampedArray by either casting, unwrapping, or cloning the Uint8ClampedList.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSUint8ClampedArray toJS;

}
