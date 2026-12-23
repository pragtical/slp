import 'dart:js_interop';

/// Conversions from JSUint16Array to Uint16List.
extension JSUint16ArrayToUint16List {

  /// Converts this JSUint16Array to a Uint16List by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  Uint16List toDart;

}
