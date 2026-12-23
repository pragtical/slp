import 'dart:js_interop';

/// Conversions from `JSArray<JSString>` directly to `List<String>`.
extension JSArrayOfJSStringToList {

  /// Converts this to a List of Strings.
  ///
  /// Note: Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  List<String> toDartStringList;

}
