import 'dart:js_interop';

/// Conversions from JSFloat64Array to Float64List.
extension JSFloat64ArrayToFloat64List {

  /// Converts this JSFloat64Array to a Float64List by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  Float64List toDart;

}
