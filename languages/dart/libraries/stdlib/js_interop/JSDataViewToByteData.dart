import 'dart:js_interop';

/// Conversions from JSDataView to ByteData.
extension JSDataViewToByteData {

  /// Converts this JSDataView to a ByteData by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  ByteData toDart;

}
