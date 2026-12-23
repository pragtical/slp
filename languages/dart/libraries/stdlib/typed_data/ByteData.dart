import 'dart:typed_data';

/// A fixed-length, random-access sequence of bytes that also provides random and unaligned access to the fixed-width integers and floating point numbers represented by those bytes.
///
/// `ByteData` may be used to pack and unpack data from external sources (such as networks or files systems), and to process large quantities of numerical data more efficiently than would be possible with ordinary List implementations. `ByteData` can save space, by eliminating the need for object headers, and time, by eliminating the need for data copies.
class ByteData implements TypedData {

  /// Creates a ByteData of the specified length (in elements), all of whose bytes are initially zero.
  ByteData(int length);

  /// Creates a ByteData view on a range of elements of `data`.
  ///
  /// Creates a view on the range of `data.buffer` which corresponds to the elements of `data` from `start` until `end`. If `data` is a typed data list, like Uint16List, then the view is on the bytes of the elements with indices from `start` until `end`. If `data` is a ByteData, it's treated like a list of bytes.
  ByteData.sublistView(TypedData data, [ int start = 0, int? end ]);

  /// Creates an ByteData view of the specified region in `buffer`.
  ///
  /// Changes in the ByteData will be visible in the byte buffer and vice versa. If the `offsetInBytes` index of the region is not specified, it defaults to zero (the first byte in the byte buffer). If the length is not provided, the view extends to the end of the byte buffer.
  ByteData.view(ByteBuffer buffer, [ int offsetInBytes = 0, int? length ]);

  /// A read-only view of this ByteData.
  ///
  /// Available since Dart 3.3.
  ByteData asUnmodifiableView();

  /// The floating point number represented by the four bytes at the specified `byteOffset` in this object, in IEEE 754 single-precision binary floating-point format (binary32).
  ///
  /// The `byteOffset` must be non-negative, and `byteOffset + 4` must be less than or equal to the length of this object.
  double getFloat32(int byteOffset, [ Endian endian = Endian.big ]);

  /// The floating point number represented by the eight bytes at the specified `byteOffset` in this object, in IEEE 754 double-precision binary floating-point format (binary64).
  ///
  /// The `byteOffset` must be non-negative, and `byteOffset + 8` must be less than or equal to the length of this object.
  double getFloat64(int byteOffset, [ Endian endian = Endian.big ]);

  /// The (possibly negative) integer represented by the byte at the specified `byteOffset` in this object, in two's complement binary representation.
  ///
  /// The return value will be between -128 and 127, inclusive.
  int getInt8(int byteOffset);

  /// The (possibly negative) integer represented by the two bytes at the specified `byteOffset` in this object, in two's complement binary form.
  ///
  /// The return value will be between -215 and 215 - 1, inclusive.
  int getInt16(int byteOffset, [ Endian endian = Endian.big ]);

  /// The (possibly negative) integer represented by the four bytes at the specified `byteOffset` in this object, in two's complement binary form.
  ///
  /// The return value will be between -231 and 231 - 1, inclusive.
  int getInt32(int byteOffset, [ Endian endian = Endian.big ]);

  /// The (possibly negative) integer represented by the eight bytes at the specified `byteOffset` in this object, in two's complement binary form.
  ///
  /// The return value will be between -263 and 263 - 1, inclusive.
  int getInt64(int byteOffset, [ Endian endian = Endian.big ]);

  /// The positive integer represented by the byte at the specified `byteOffset` in this object, in unsigned binary form.
  ///
  /// The return value will be between 0 and 255, inclusive.
  int getUint8(int byteOffset);

  /// The positive integer represented by the two bytes starting at the specified `byteOffset` in this object, in unsigned binary form.
  ///
  /// The return value will be between 0 and 216 - 1, inclusive.
  int getUint16(int byteOffset, [ Endian endian = Endian.big ]);

  /// The positive integer represented by the four bytes starting at the specified `byteOffset` in this object, in unsigned binary form.
  ///
  /// The return value will be between 0 and 232 - 1, inclusive.
  int getUint32(int byteOffset, [ Endian endian = Endian.big ]);

  /// The positive integer represented by the eight bytes starting at the specified `byteOffset` in this object, in unsigned binary form.
  ///
  /// The return value will be between 0 and 264 - 1, inclusive.
  int getUint64(int byteOffset, [ Endian endian = Endian.big ]);

  /// Sets the four bytes starting at the specified `byteOffset` in this object to the IEEE 754 single-precision binary floating-point (binary32) representation of the specified `value`.
  ///
  /// Note that this method can lose precision. The input `value` is a 64-bit floating point value, which will be converted to 32-bit floating point value by IEEE 754 rounding rules before it is stored. If `value` cannot be represented exactly as a binary32, it will be converted to the nearest binary32 value. If two binary32 values are equally close, the one whose least significant bit is zero will be used. Note that finite (but large) values can be converted to infinity, and small non-zero values can be converted to zero.
  void setFloat32(int byteOffset, double value, [ Endian endian = Endian.big ]);

  /// Sets the eight bytes starting at the specified `byteOffset` in this object to the IEEE 754 double-precision binary floating-point (binary64) representation of the specified `value`.
  ///
  /// The `byteOffset` must be non-negative, and `byteOffset + 8` must be less than or equal to the length of this object.
  void setFloat64(int byteOffset, double value, [ Endian endian = Endian.big ]);

  /// Sets the byte at the specified `byteOffset` in this object to the two's complement binary representation of the specified `value`, which must fit in a single byte.
  ///
  /// In other words, `value` must be between -128 and 127, inclusive.
  void setInt8(int byteOffset, int value);

  /// Sets the two bytes starting at the specified `byteOffset` in this object to the two's complement binary representation of the specified `value`, which must fit in two bytes.
  ///
  /// In other words, `value` must lie between -215 and 215 - 1, inclusive.
  void setInt16(int byteOffset, int value, [ Endian endian = Endian.big ]);

  /// Sets the four bytes starting at the specified `byteOffset` in this object to the two's complement binary representation of the specified `value`, which must fit in four bytes.
  ///
  /// In other words, `value` must lie between -231 and 231 - 1, inclusive.
  void setInt32(int byteOffset, int value, [ Endian endian = Endian.big ]);

  /// Sets the eight bytes starting at the specified `byteOffset` in this object to the two's complement binary representation of the specified `value`, which must fit in eight bytes.
  ///
  /// In other words, `value` must lie between -263 and 263 - 1, inclusive.
  void setInt64(int byteOffset, int value, [ Endian endian = Endian.big ]);

  /// Sets the byte at the specified `byteOffset` in this object to the unsigned binary representation of the specified `value`, which must fit in a single byte.
  ///
  /// In other words, `value` must be between 0 and 255, inclusive.
  void setUint8(int byteOffset, int value);

  /// Sets the two bytes starting at the specified `byteOffset` in this object to the unsigned binary representation of the specified `value`, which must fit in two bytes.
  ///
  /// In other words, `value` must be between 0 and 216 - 1, inclusive.
  void setUint16(int byteOffset, int value, [ Endian endian = Endian.big ]);

  /// Sets the four bytes starting at the specified `byteOffset` in this object to the unsigned binary representation of the specified `value`, which must fit in four bytes.
  ///
  /// In other words, `value` must be between 0 and 232 - 1, inclusive.
  void setUint32(int byteOffset, int value, [ Endian endian = Endian.big ]);

  /// Sets the eight bytes starting at the specified `byteOffset` in this object to the unsigned binary representation of the specified `value`, which must fit in eight bytes.
  ///
  /// In other words, `value` must be between 0 and 264 - 1, inclusive.
  void setUint64(int byteOffset, int value, [ Endian endian = Endian.big ]);

}
