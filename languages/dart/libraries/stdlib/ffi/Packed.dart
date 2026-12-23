import 'dart:ffi';

/// Annotation to specify on `Struct` subtypes to indicate that its members need to be packed.
///
/// Valid values for memberAlignment are 1, 2, 4, 8, and 16.
class Packed {

  /// Declared by `dart:ffi`. Use `Packed(int memberAlignment);` on `Packed`.
  Packed(int memberAlignment);

  /// Declared by `dart:ffi`. Use `int memberAlignment;` on `Packed`.
  int memberAlignment;

}
