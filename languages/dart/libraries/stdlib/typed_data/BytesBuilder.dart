import 'dart:typed_data';

/// Builds a list of bytes, allowing bytes and lists of bytes to be added at the end.
///
/// Used to efficiently collect bytes and lists of bytes.
class BytesBuilder {

  /// Construct a new empty BytesBuilder.
  ///
  /// If `copy` is true (the default), the created builder is a copying builder. A copying builder maintains its own internal buffer and copies the bytes added to it eagerly.
  BytesBuilder({ bool copy = true, });

  /// Appends `bytes` to the current contents of this builder.
  ///
  /// Each value of `bytes` will be truncated to an 8-bit value in the range 0 .. 255.
  void add(List<int> bytes);

  /// Appends `byte` to the current contents of this builder.
  ///
  /// The `byte` will be truncated to an 8-bit value in the range 0 .. 255.
  void addByte(int byte);

  /// Clears the contents of this builder.
  ///
  /// The current contents are discarded and this builder becomes empty.
  void clear();

  /// Whether the buffer is empty.
  bool isEmpty;

  /// Whether the buffer is non-empty.
  bool isNotEmpty;

  /// The number of bytes in this builder.
  int length;

  /// Returns the bytes currently contained in this builder and clears it.
  ///
  /// The returned list may be a view of a larger buffer.
  Uint8List takeBytes();

  /// Returns a copy of the current byte contents of this builder.
  ///
  /// Leaves the contents of this builder intact.
  Uint8List toBytes();

}
