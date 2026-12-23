import 'dart:js_interop';

/// Conversions from `JSArray<JSBoolean?>` directly to `List<bool?>`.
extension JSArrayOfNullableJSBooleanToList {

  /// Converts this to List of nullable bools.
  ///
  /// Note: Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  List<bool?> toDartBoolList;

}
