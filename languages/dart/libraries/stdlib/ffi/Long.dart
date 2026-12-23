import 'dart:ffi';

/// The C `long int`, aka. `long`, type.
///
/// Typically a signed 32- or 64-bit integer. For a guaranteed 32-bit integer, use Int32 with the C `int32_t` type. For a guaranteed 64-bit integer, use Int64 with the C `int64_t` type. For an `unsigned long`, use UnsignedLong.
class Long extends AbiSpecificInteger {

  /// Declared by `dart:ffi`. Use `Long();` on `Long`.
  Long();

}
