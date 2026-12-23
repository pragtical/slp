import 'dart:js_interop';

/// Conversions from `JSArray<JSNumber>` directly to Dart lists.
extension JSArrayOfJSNumberToList {

  /// Converts this to a List of doubles.
  ///
  /// Note: Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  List<double> toDartDoubleList;

  /// Converts this to a List of ints.
  ///
  /// Note: Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  List<int> toDartIntList;

}
