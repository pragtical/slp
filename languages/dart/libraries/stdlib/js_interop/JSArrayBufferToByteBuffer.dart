import 'dart:js_interop';

/// Conversions from JSArrayBuffer to ByteBuffer.
extension JSArrayBufferToByteBuffer {

  /// Converts this JSArrayBuffer to a ByteBuffer by either casting or wrapping it.
  ///
  /// Depending on whether code is compiled to JavaScript or Wasm, this conversion will have different semantics.
  ByteBuffer toDart;

}
