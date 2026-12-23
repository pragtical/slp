import 'dart:ffi';

/// The C `char` type.
///
/// Typically a signed or unsigned 8-bit integer. For a guaranteed 8-bit integer, use Int8 with the C `int8_t` type or Uint8 with the C `uint8_t` type. For a specifically `signed` or `unsigned` `char`, use SignedChar or UnsignedChar.
class Char extends AbiSpecificInteger {

  /// Declared by `dart:ffi`. Use `Char();` on `Char`.
  Char();

}
