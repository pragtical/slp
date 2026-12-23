import 'dart:js_interop';

/// Conversions from Int32List to JSInt32Array.
extension Int32ListToJSInt32Array {

  /// Converts this Int32List to a JSInt32Array by either casting, unwrapping, or cloning the Int32List.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSInt32Array toJS;

}
