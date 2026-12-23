import 'dart:js_interop';

/// Conversions from Object to JSBoxedDartObject.
extension ObjectToJSBoxedDartObject {

  /// A JavaScript object that wraps this Object.
  ///
  /// There are no usable members in the resulting JSBoxedDartObject and you may get a new JSBoxedDartObject when calling toJSBox on the same Dart Object.
  JSBoxedDartObject toJSBox;

}
