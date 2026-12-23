import 'dart:js_interop';

/// Conversions from JSUint8ClampedArray to Uint8ClampedList.
extension JSUint8ClampedArrayToUint8ClampedList {

  /// Converts this JSUint8ClampedArray to a Uint8ClampedList by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  Uint8ClampedList toDart;

}
