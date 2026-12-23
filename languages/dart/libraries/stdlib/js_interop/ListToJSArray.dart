import 'dart:js_interop';

/// Conversions from List to JSArray.
extension ListToJSArray {

  /// Converts this List to a JSArray by either casting, unwrapping, or cloning the List.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSArray<T> toJS;

  /// Converts this List to a JSArray by either casting, unwrapping, or proxying the List.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSArray<T> toJSProxyOrRef;

}
