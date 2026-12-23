import 'dart:js';

/// A proxy on a JavaScript object.
///
/// The properties of the JavaScript object are accessible via the `[]` and `[]=` operators. Methods are callable via callMethod.
class JsObject {

  /// Constructs a JsObject that proxies a native Dart object; for expert use only.
  ///
  /// Use this constructor only if you wish to get access to JavaScript properties attached to a browser host object, such as a Node or Blob, that is normally automatically converted into a native Dart object.
  JsObject.fromBrowserObject(Object object);

  /// Recursively converts a JSON-like collection of Dart objects to a collection of JavaScript objects and returns a JsObject proxy to it.
  ///
  /// `object` must be a Map or Iterable, the contents of which are also converted. Maps and Iterables are copied to a new JavaScript object. Primitives and other transferable values are directly converted to their JavaScript type, and all other objects are proxied.
  JsObject.jsify(Object object);

  /// Constructs a JavaScript object from its native `constructor` and returns a proxy to it.
  JsObject(JsFunction constructor, [ List? arguments ]);

  /// Calls `method` on the JavaScript object with the arguments `args` and returns the result.
  ///
  /// The type of `method` must be either String or num.
  dynamic callMethod(Object method, [ List? args ]);

  /// Removes `property` from the JavaScript object.
  ///
  /// This is the equivalent of the `delete` operator in JavaScript.
  void deleteProperty(Object property);

  /// Returns `true` if the JavaScript object contains the specified property either directly or though its prototype chain.
  ///
  /// This is the equivalent of the `in` operator in JavaScript.
  bool hasProperty(Object property);

  /// The hash code for this object.
  ///
  /// A hash code is a single integer which represents the state of the object that affects operator == comparisons.
  int hashCode;

  /// Returns `true` if the JavaScript object has `type` in its prototype chain.
  ///
  /// This is the equivalent of the `instanceof` operator in JavaScript.
  bool instanceof(JsFunction type);

  /// The equality operator.
  ///
  /// The default behavior for all Objects is to return true if and only if this object and `other` are the same object.
  bool operator ==(Object other);

  /// Returns the value associated with `property` from the proxied JavaScript object.
  ///
  /// The type of `property` must be either String or num.
  dynamic operator [](Object property);

  /// Declared by `dart:js`. Use `void operator []=(Object property, Object? value);` on `JsObject`.
  void operator []=(Object property, Object? value);

  /// Returns the result of the JavaScript objects `toString` method.
  String toString();

}
