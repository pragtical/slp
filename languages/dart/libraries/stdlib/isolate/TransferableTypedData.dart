import 'dart:isolate';

/// An efficiently transferable sequence of byte values.
///
/// A TransferableTypedData is created from a number of bytes. This will take time proportional to the number of bytes.
class TransferableTypedData {

  /// Creates a new TransferableTypedData containing the bytes of `list`.
  ///
  /// It must be possible to create a single Uint8List containing the bytes, so if there are more bytes than what the platform allows in a single Uint8List, then creation fails.
  TransferableTypedData.fromList(List<TypedData> list);

  /// Creates a new ByteBuffer containing the bytes stored in this TransferableTypedData.
  ///
  /// The TransferableTypedData is a cross-isolate single-use resource. This method must not be called more than once on the same underlying transferable bytes, even if the calls occur in different isolates.
  ByteBuffer materialize();

}
