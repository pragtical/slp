use std::simd::ToBytes;

/// Converts SIMD vectors to vectors of bytes
impl ToBytes {

  /// Creates an integer value from its representation as a byte array in big endian.
  pub fn from_be_bytes(bytes: Self::Bytes) -> Self { unimplemented!() }

  /// Creates an integer value from its representation as a byte array in little endian.
  pub fn from_le_bytes(bytes: Self::Bytes) -> Self { unimplemented!() }

  /// Creates a native endian integer value from its memory representation as a byte array in native endianness.
  pub fn from_ne_bytes(bytes: Self::Bytes) -> Self { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in big-endian (network) byte order.
  pub fn to_be_bytes(self) -> Self::Bytes { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in little-endian byte order.
  pub fn to_le_bytes(self) -> Self::Bytes { unimplemented!() }

  /// Returns the memory representation of this integer as a byte array in native byte order.
  pub fn to_ne_bytes(self) -> Self::Bytes { unimplemented!() }

}
