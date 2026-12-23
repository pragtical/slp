import 'dart:js_interop';

/// Conversions from JSArray to List.
extension JSArrayToList {

  /// Converts this JSArray to a List by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  List<T> toDart;

}
