import 'dart:typed_data';

/// Endianness of number representation.
///
/// The order of bytes in memory of a number representation, with little endian having the least significant byte first, and big endian (aka. network byte order) having the most significant byte first.
class Endian {

  /// Declared by `dart:typed_data`. Use `static const Endian big;` on `Endian`.
  static const Endian big;

  /// Declared by `dart:typed_data`. Use `Endian host;` on `Endian`.
  Endian host;

  /// Declared by `dart:typed_data`. Use `static const Endian little;` on `Endian`.
  static const Endian little;

}
