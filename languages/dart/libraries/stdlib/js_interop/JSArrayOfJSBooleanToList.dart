import 'dart:js_interop';

/// Conversions from `JSArray<JSBoolean>` directly to `List<bool>`.
extension JSArrayOfJSBooleanToList {

  /// Converts this to List of bools.
  ///
  /// Note: Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  List<bool> toDartBoolList;

}
