import 'dart:typed_data';

/// A typed view of a sequence of bytes.
///
/// It is a compile-time error for a class to attempt to extend or implement `TypedData`.
class TypedData {

  /// The byte buffer associated with this object.
  ByteBuffer buffer;

  /// The number of bytes in the representation of each element in this list.
  int elementSizeInBytes;

  /// The length of this view, in bytes.
  int lengthInBytes;

  /// The offset of this view into the underlying byte buffer, in bytes.
  int offsetInBytes;

}
