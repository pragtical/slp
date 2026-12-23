import 'dart:js_interop';

/// Conversions from Float32List to JSFloat32Array.
extension Float32ListToJSFloat32Array {

  /// Converts this Float32List to a JSFloat32Array by either casting, unwrapping, or cloning the Float32List.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSFloat32Array toJS;

}
