import 'dart:ffi';

/// The C `long long` type.
///
/// Typically a signed 64-bit integer. For a guaranteed 64-bit integer, use Int64 with the C `int64_t` type. For an `unsigned long long`, use UnsignedLongLong.
class LongLong extends AbiSpecificInteger {

  /// Declared by `dart:ffi`. Use `LongLong();` on `LongLong`.
  LongLong();

}
