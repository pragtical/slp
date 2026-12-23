import 'dart:js_interop';

/// Conversions from JSInt16Array to Int16List.
extension JSInt16ArrayToInt16List {

  /// Converts this JSInt16Array to a Int16List by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  Int16List toDart;

}
