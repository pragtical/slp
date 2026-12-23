import 'dart:js_interop';

/// Conversions from Int16List to JSInt16Array.
extension Int16ListToJSInt16Array {

  /// Converts this Int16List to a JSInt16Array by either casting, unwrapping, or cloning the Int16List.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSInt16Array toJS;

}
