/// Interoperability, "interop" for short, with JavaScript and browser APIs.
///
/// JavaScript interop allows a Dart program to interact with a JavaScript runtime. This can, for example, be to access JavaScript declarations and interact with JavaScript values, or to adapt Dart values so that they can be passed to and used by JavaScript code.
library js_interop;

import 'dart:js_interop';

/// JS type equivalent for `undefined` for interop member return types.
///
/// Prefer using `void` instead of this.
typedef JSVoid = JSVoidType;

/// An annotation that indicates a JS annotated class is structural and does not have a known JavaScript prototype.
///
/// A class marked with anonymous allows external factories with named parameters. Invoking these factories creates JavaScript object literals with name-value pairs corresponding to any named parameters and their values. If there are no named parameters, an empty JavaScript object is created.
const _Anonymous anonymous;

/// Given a instance of a Dart class that contains an `@JSExport` annotation, creates a JavaScript object that wraps the given Dart object.
///
/// The object literal will be a map of properties, which are either the written instance member names or their renames, to callbacks that call the corresponding Dart instance members.
JSObject createJSInteropWrapper<T extends Object>(T dartObject, [ JSObject? prototype = null ]);

/// The global scope that is used to find user-declared interop members.
///
/// For example:
JSObject globalContext;

/// Dynamically imports a JavaScript module with the given `moduleName` using the JavaScript `import()` syntax.
///
/// See https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Operators/import for more details.
JSPromise<JSObject> importModule(JSAny moduleName);

/// Returns true if the underlying JavaScript values of `a` and `b` are identical.
///
/// The semantics are equivalent to the `===` operator in JavaScript. For backends that do not directly use JS values, the underlying JS value backing the native object will be compared using JS `===`. This should mean that the result of this should be consistent across backends unlike identical which only compares the native references.
bool jsIdentical(Object? a, Object? b);

/// staticInterop enables the JS annotated class to be treated as a "static" interop class.
///
/// These classes allow interop with native types, like the ones in `dart:html`. These classes implicitly all erase to the internal interceptor `JavaScriptObject`, so they can be freely casted to and from other staticInterop types, `dart:html` types, and `JSObject` from `dart:js_interop`. Non-staticInterop `package:js` types can be casted to staticInterop types, but the reverse can fail if the underlying value is a `@Native`-reserved type (like `dart:html` types).
const _StaticInterop staticInterop;
