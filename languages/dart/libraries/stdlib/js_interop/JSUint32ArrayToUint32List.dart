import 'dart:js_interop';

/// Conversions from JSUint32Array to Uint32List.
extension JSUint32ArrayToUint32List {

  /// Converts this JSUint32Array to a Uint32List by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  Uint32List toDart;

}
