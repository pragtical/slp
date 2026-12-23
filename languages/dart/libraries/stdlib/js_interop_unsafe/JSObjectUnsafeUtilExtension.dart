import 'dart:js_interop_unsafe';

/// Utility methods to check, get, set, and call properties on a JSObject.
///
/// See the JavaScript specification for more details on using properties.
extension JSObjectUnsafeUtilExtension {

  /// Calls `method` on this JSObject with up to four arguments.
  ///
  /// Returns the result of calling `method`, which must be an `R`.
  R callMethod<R extends JSAny?>(JSAny method, [ JSAny? arg1, JSAny? arg2, JSAny? arg3, JSAny? arg4, ]);

  /// Calls `method` on this JSObject with a variable number of `arguments`.
  ///
  /// Returns the result of calling `method`, which must be an `R`.
  R callMethodVarArgs<R extends JSAny?>(JSAny method, [ List<JSAny?>? arguments ]);

  /// Deletes the property with key `property` from this JSObject.
  ///
  /// Uses JavaScript's `delete` to delete the property.
  JSBoolean delete(JSAny property);

  /// The value of the property key `property` of this JSObject.
  R getProperty<R extends JSAny?>(JSAny property);

  /// Shorthand helper for hasProperty to check whether this JSObject contains the property key `property`, but takes and returns a Dart value.
  bool has(String property);

  /// Whether or not this JSObject contains the property key `property`.
  ///
  /// Uses JavaScript's `in` to check.
  JSBoolean hasProperty(JSAny property);

  /// Shorthand helper for getProperty to get the value of the property key `property` of this JSObject, but takes a Dart value.
  JSAny? operator [](String property);

  /// Shorthand helper for setProperty to write the `value` of the property key `property` of this JSObject, but takes a Dart value.
  void operator []=(String property, JSAny? value);

  /// Write the `value` of property key `property` of this JSObject.
  void setProperty(JSAny property, JSAny? value);

}
