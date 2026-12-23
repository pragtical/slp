import 'dart:ffi';

/// Method which must not be invoked dynamically.
extension DynamicLibraryExtension {

  /// Looks up a native function and returns it as a Dart function.
  ///
  /// `T` is the C function signature, and `F` is the Dart function signature.
  F lookupFunction<T extends Function, F extends Function>(String symbolName, { bool isLeaf = false, });

}
