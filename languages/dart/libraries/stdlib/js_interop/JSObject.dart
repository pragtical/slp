import 'dart:js_interop';

/// A JavaScript `Object`.
///
/// JSObject is the supertype of all JavaScript objects, but not other JS types, like primitives. See https://dart.dev/interop/js-interop for more details on how to use JavaScript interop.
extension type JSObject {

  /// Creates a JSObject from an object provided by an earlier interop library.
  ///
  /// Accepts, for example, the types created using `package:js` or `dart:html`.
  JSObject.fromInteropObject(Object interopObject);

  /// Creates a new empty JavaScript object.
  ///
  /// The object is created using the JavaScript object initializer syntax (`{}`), and this constructor is more efficient than `{}.jsify()`.
  JSObject();

  /// The JavaScript prototype of the JavaScript `value`, if any.
  ///
  /// If `value` is a primitive value, the result is the prototype of its object wrapper, as if converted by the JavaScript `Object(value)` first.
  static JSObject? getPrototypeOf(JSAny value);

}
