import 'dart:js_interop';

/// Conversions from JSNumber to double or int.
extension JSNumberToNumber {

  /// Converts this JSNumber to a double.
  double toDartDouble;

  /// Converts this JSNumber to an int.
  ///
  /// If this JSNumber is not an integer value, throws.
  int toDartInt;

}
