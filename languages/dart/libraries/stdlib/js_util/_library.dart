/// Utility methods to manipulate `package:js` annotated JavaScript interop objects in cases where the name to call is not known at runtime.
///
/// You should usually use `dart:js_interop` instead of this library. To learn more, check out the JS interop documentation.
library js_util;

import 'dart:js_util';

/// Perform JavaScript addition (`+`) on two values.
T add<T>(Object? first, Object? second);

/// Returns a wrapper around function `f` that can be called from JavaScript using `package:js` JavaScript interop.
///
/// The calling conventions in Dart web backends differ from JavaScript and so, by default, it is not possible to call a Dart function directly. Wrapping with `allowInterop` creates a function that can be called from JavaScript or Dart. The semantics of the wrapped function are still more strict than JavaScript, and the function will throw if called with too many or too few arguments.
F allowInterop<F extends Function>(F f);

/// Returns a wrapper around function `f` that can be called from JavaScript using `package:js` JavaScript interop, passing JavaScript `this` as the first argument.
///
/// See allowInterop.
Function allowInteropCaptureThis(Function f);

/// Perform JavaScript logical and comparison (`&&`) of two expressions.
T and<T>(Object? first, Object? second);

/// Declared by `dart:js_util`. Use `T callConstructor<T>(Object constr, List<Object?>? arguments);`.
T callConstructor<T>(Object constr, List<Object?>? arguments);

/// Declared by `dart:js_util`. Use `T callMethod<T>(Object o, Object method, List<Object?> args);`.
T callMethod<T>(Object o, Object method, List<Object?> args);

/// Given a Dart object that is marked exportable, creates a JS object literal that forwards to that Dart class. Look at the `@JSExport` annotation to determine what constitutes "exportable" for a Dart class. The object literal will be a map of export names (which are either the written instance member names or their rename) to their respective Dart instance members.
///
/// For example:
Object createDartExport<T extends Object>(T dartObject);

/// Given a `@staticInterop` type T and an instance `dartMock` of a Dart class U that implements the external extension members of T, creates a forwarding mock.
///
/// Optionally, you may provide a JS prototype object e.g. the JS value `Window.prototype` using `proto`. This allows instanceof and is checks with `@Native` types to pass with the returned forwarding mock.
T createStaticInteropMock<T extends Object, U extends Object>(U dartMock, [ Object? proto = null ]);

/// Effectively the inverse of jsify, dartify Takes a JavaScript object, and converts it to a Dart based object. Only JS primitives, arrays, or 'map' like JS objects are supported.
Object? dartify(Object? o);

/// Perform JavaScript delete operator (`delete`) on the given property of the given object.
bool delete<T>(Object o, Object property);

/// Perform JavaScript division (`/`) on two values.
T divide<T>(Object? first, Object? second);

/// Perform JavaScript equality comparison (`==`) on two values.
bool equal<T>(Object? first, Object? second);

/// Perform JavaScript exponentiation (`**`) on two values.
T exponentiate<T>(Object? first, Object? second);

/// Declared by `dart:js_util`. Use `T getProperty<T>(Object o, Object name);`.
T getProperty<T>(Object o, Object name);

/// Declared by `dart:js_util`. Use `Object globalThis;`.
Object globalThis;

/// Perform JavaScript greater than comparison (`>`) of two values.
bool greaterThan<T>(Object? first, Object? second);

/// Perform JavaScript greater than or equal comparison (`>=`) of two values.
bool greaterThanOrEqual<T>(Object? first, Object? second);

/// Declared by `dart:js_util`. Use `bool hasProperty(Object o, Object name);`.
bool hasProperty(Object o, Object name);

/// Like instanceof only takes a String for the object name instead of a constructor object.
bool instanceOfString(Object? element, String objectType);

/// Check whether `o` is an instance of `type`.
///
/// The value in `type` is expected to be a JS-interop object that represents a valid JavaScript constructor function.
bool instanceof(Object? o, Object type);

/// Returns `true` if a given object is a JavaScript array.
bool isJavaScriptArray(dynamic value);

/// Returns `true` if a given object is a simple JavaScript object.
bool isJavaScriptSimpleObject(dynamic value);

/// Determines if the given object is truthy or falsy.
bool isTruthy<T>(Object? o);

/// Recursively converts a JSON-like collection to JavaScript compatible representation.
///
/// WARNING: performance of this method is much worse than other util methods in this library. Only use this method as a last resort. Prefer instead to use `@anonymous` `@JS()` annotated classes to create map-like objects for JS interop.
dynamic jsify(Object? object);

/// Perform JavaScript less than comparison (`<`) of two values.
bool lessThan<T>(Object? first, Object? second);

/// Perform JavaScript less than or equal comparison (`<=`) of two values.
bool lessThanOrEqual<T>(Object? first, Object? second);

/// Perform JavaScript remainder (`%`) on two values.
T modulo<T>(Object? first, Object? second);

/// Perform JavaScript multiplication (`*`) on two values.
T multiply<T>(Object? first, Object? second);

/// Declared by `dart:js_util`. Use `T newObject<T>();`.
T newObject<T>();

/// Perform JavaScript logical not (`!`) on the given object.
T not<T>(Object? o);

/// Perform JavaScript inequality comparison (`!=`) on two values.
bool notEqual<T>(Object? first, Object? second);

/// Returns the prototype of a given object. Equivalent to `Object.getPrototypeOf`.
Object? objectGetPrototypeOf(Object? object);

/// Returns the keys for a given object. Equivalent to `Object.keys(object)`.
List<Object?> objectKeys(Object? object);

/// Returns the `Object` prototype. Equivalent to `Object.prototype`.
Object? objectPrototype;

/// Perform JavaScript logical or comparison (`||`) of two expressions.
T or<T>(Object? first, Object? second);

/// Converts a JavaScript Promise to a Dart Future.
Future<T> promiseToFuture<T>(Object jsPromise);

/// Declared by `dart:js_util`. Use `T setProperty<T>(Object o, Object name, T? value);`.
T setProperty<T>(Object o, Object name, T? value);

/// Perform JavaScript strict equality comparison (`===`) on two values.
bool strictEqual<T>(Object? first, Object? second);

/// Perform JavaScript strict inequality comparison (`!==`) on two values.
bool strictNotEqual<T>(Object? first, Object? second);

/// Perform JavaScript subtraction (`-`) on two values.
T subtract<T>(Object? first, Object? second);

/// Perform JavaScript `typeof` operator on the given object and determine if the result is equal to the given type. Exposes the whole `typeof` equal expression to maximize browser optimization.
bool typeofEquals<T>(Object? o, String type);

/// Perform JavaScript unsigned right shift operator (`>>>`) on the given left operand by the amount specified by the given right operand.
num unsignedRightShift(Object? leftOperand, Object? rightOperand);
