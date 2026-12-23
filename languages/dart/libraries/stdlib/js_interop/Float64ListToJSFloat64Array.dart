import 'dart:js_interop';

/// Conversions from Float64List to JSFloat64Array.
extension Float64ListToJSFloat64Array {

  /// Converts this Float64List to a JSFloat64Array by either casting, unwrapping, or cloning the Float64List.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSFloat64Array toJS;

}
