import 'dart:js_interop';

/// Conversions from JSInt8Array to Int8List.
extension JSInt8ArrayToInt8List {

  /// Converts this JSInt8Array to a Int8List by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  Int8List toDart;

}
