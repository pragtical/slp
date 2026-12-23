import 'dart:js_interop';

/// Conversions from `List<String>` directly to `JSArray<JSString>`.
extension ListOfNullableStringToJSArray {

  /// Converts this to a JSArray of nullable JSStrings.
  ///
  /// Note: Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSArray<JSString?> toJS;

}
