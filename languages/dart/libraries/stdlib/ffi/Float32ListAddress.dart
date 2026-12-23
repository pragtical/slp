import 'dart:ffi';

/// Use `Float32ListAddress` from `dart:ffi` as a extension type.
extension Float32ListAddress {

  /// The memory address of the underlying data.
  ///
  /// An expression of the form `expression.address` denoting this `address` can only occurr as an entire argument expression in the invocation of a leaf Native external function.
  Pointer<Float> address;

}
