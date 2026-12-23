import 'dart:js_interop';

/// A JavaScript `Function` value.
///
/// The type parameter `T` is the Dart type signature that corresponds to the signature of the JavaScript function. It is purely descriptive and provides static type checking in Dart, but does not enforce runtime checks on the JavaScript side.
extension type JSFunction {

  /// The number of arguments declared for this function.
  int length;

  /// The name used when declaring this function.
  ///
  /// Anonymous functions' names are empty strings.
  String name;

}
