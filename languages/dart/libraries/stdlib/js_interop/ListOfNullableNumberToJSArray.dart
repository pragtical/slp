import 'dart:js_interop';

/// Conversions from `List<num>` directly to `JSArray<JSNumber>`.
extension ListOfNullableNumberToJSArray {

  /// Converts this to a JSArray of nullable JSNumbers.
  ///
  /// Note: Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSArray<JSNumber?> toJS;

}
