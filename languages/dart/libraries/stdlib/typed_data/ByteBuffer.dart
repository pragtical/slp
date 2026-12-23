import 'dart:typed_data';

/// A sequence of bytes underlying a typed data object.
///
/// Used to process large quantities of binary or numerical data more efficiently using a typed view.
class ByteBuffer {

  /// Creates a ByteData view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `ByteData` will also change the buffer, and vice versa.
  ByteData asByteData([ int offsetInBytes = 0, int? length ]);

  /// Creates a Float32List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Float32List` will also change the buffer, and vice versa.
  Float32List asFloat32List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Float32x4List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Float32x4List` will also change the buffer, and vice versa.
  Float32x4List asFloat32x4List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Float64List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Float64List` will also change the buffer, and vice versa.
  Float64List asFloat64List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Float64x2List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Float64x2List` will also change the buffer, and vice versa.
  Float64x2List asFloat64x2List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Int8List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Int8List` will also change the buffer, and vice versa.
  Int8List asInt8List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Int16List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Int16List` will also change the buffer, and vice versa.
  Int16List asInt16List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Int32List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Int32List` will also change the buffer, and vice versa.
  Int32List asInt32List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Int32x4List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Int32x4List` will also change the buffer, and vice versa.
  Int32x4List asInt32x4List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Int64List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Int64List` will also change the buffer, and vice versa.
  Int64List asInt64List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Uint8ClampedList view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Uint8ClampedList` will also change the buffer, and vice versa.
  Uint8ClampedList asUint8ClampedList([ int offsetInBytes = 0, int? length ]);

  /// Creates a Uint8List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Uint8List` will also change the buffer, and vice versa.
  Uint8List asUint8List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Uint16List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Uint16List` will also change the buffer, and vice versa.
  Uint16List asUint16List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Uint32List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Uint32List` will also change the buffer, and vice versa.
  Uint32List asUint32List([ int offsetInBytes = 0, int? length ]);

  /// Creates a Uint64List view of a region of this byte buffer.
  ///
  /// The view is backed by the bytes of this byte buffer. Any changes made to the `Uint64List` will also change the buffer, and vice versa.
  Uint64List asUint64List([ int offsetInBytes = 0, int? length ]);

  /// The length of this byte buffer, in bytes.
  int lengthInBytes;

}
