import 'dart:js_interop';

/// Conversions from `List<bool>` directly to `JSArray<JSBoolean>`.
extension ListOfNullableBoolToJSArray {

  /// Converts this to a JSArray of nullable JSBooleans.
  ///
  /// Note: Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSArray<JSBoolean?> toJS;

}
