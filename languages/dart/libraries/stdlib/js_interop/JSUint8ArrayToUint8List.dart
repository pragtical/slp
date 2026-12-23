import 'dart:js_interop';

/// Conversions from JSUint8Array to Uint8List.
extension JSUint8ArrayToUint8List {

  /// Converts this JSUint8Array to a Uint8List by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  Uint8List toDart;

}
