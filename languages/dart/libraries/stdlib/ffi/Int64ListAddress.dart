import 'dart:ffi';

/// Use `Int64ListAddress` from `dart:ffi` as a extension type.
extension Int64ListAddress {

  /// The memory address of the underlying data.
  ///
  /// An expression of the form `expression.address` denoting this `address` can only occurr as an entire argument expression in the invocation of a leaf Native external function.
  Pointer<Int64> address;

}
