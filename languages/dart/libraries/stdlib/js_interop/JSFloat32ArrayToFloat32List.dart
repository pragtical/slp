import 'dart:js_interop';

/// Conversions from JSFloat32Array to Float32List.
extension JSFloat32ArrayToFloat32List {

  /// Converts this JSFloat32Array to a Float32List by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  Float32List toDart;

}
