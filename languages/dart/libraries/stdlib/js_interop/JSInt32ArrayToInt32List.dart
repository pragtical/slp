import 'dart:js_interop';

/// Conversions from JSInt32Array to Int32List.
extension JSInt32ArrayToInt32List {

  /// Converts this JSInt32Array to a Int32List by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  Int32List toDart;

}
