import 'dart:ffi';

/// The C `wchar_t` type.
///
/// The signedness of `wchar_t` is undefined in C. Here, it is exposed as the defaults on the tested Abis.
class WChar extends AbiSpecificInteger {

  /// Declared by `dart:ffi`. Use `WChar();` on `WChar`.
  WChar();

}
