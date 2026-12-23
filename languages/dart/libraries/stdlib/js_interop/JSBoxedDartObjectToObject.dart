import 'dart:js_interop';

/// Conversions from JSBoxedDartObject to Object.
extension JSBoxedDartObjectToObject {

  /// The Dart Object that this JSBoxedDartObject wrapped.
  ///
  /// Throws an Exception if the Dart runtime was not the same as the one in which the Object was wrapped or if this was not a wrapped Dart Object.
  Object toDart;

}
