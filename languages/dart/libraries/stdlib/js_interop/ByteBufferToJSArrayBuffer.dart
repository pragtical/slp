import 'dart:js_interop';

/// Conversions from ByteBuffer to JSArrayBuffer.
extension ByteBufferToJSArrayBuffer {

  /// Converts this ByteBuffer to a JSArrayBuffer by either casting, unwrapping, or cloning the ByteBuffer.
  ///
  /// Throws if the ByteBuffer is backed by a JS `SharedArrayBuffer`.
  JSArrayBuffer toJS;

}
