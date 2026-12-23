import 'dart:ffi';

/// The supertype of all Abi-specific integer types.
///
/// Abi-specific integers should extend this class and annotate it with AbiSpecificIntegerMapping to declare the integer size and signedness for Abi.values.
class AbiSpecificInteger implements SizedNativeType {

  /// Declared by `dart:ffi`. Use `AbiSpecificInteger();` on `AbiSpecificInteger`.
  AbiSpecificInteger();

}
