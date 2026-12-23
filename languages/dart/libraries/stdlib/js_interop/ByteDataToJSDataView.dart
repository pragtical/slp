import 'dart:js_interop';

/// Conversions from ByteData to JSDataView.
extension ByteDataToJSDataView {

  /// Converts this ByteData to a JSDataView by either casting, unwrapping, or cloning the ByteData.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  JSDataView toJS;

}
