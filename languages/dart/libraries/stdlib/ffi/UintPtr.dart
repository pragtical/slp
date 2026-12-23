import 'dart:ffi';

/// The C `uintptr_t` type.
///
/// The UintPtr type is a native type, and should not be constructed in Dart code. It occurs only in native type signatures and as annotation on Struct and Union fields.
class UintPtr extends AbiSpecificInteger {

  /// Declared by `dart:ffi`. Use `UintPtr();` on `UintPtr`.
  UintPtr();

}
