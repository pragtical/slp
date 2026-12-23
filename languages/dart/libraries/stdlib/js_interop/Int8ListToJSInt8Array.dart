import 'dart:js_interop';

/// Conversions from Int8List to JSInt8Array.
extension Int8ListToJSInt8Array {

  /// Converts this Int8List to a JSInt8Array by either casting, unwrapping, or cloning the Int8List.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSInt8Array toJS;

}
