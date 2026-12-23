import 'dart:js_interop';

/// Common utility functions that are useful for any JavaScript value.
extension JSAnyUtilityExtension {

  /// Converts a JavaScript JSON-like value to the Dart equivalent if possible.
  ///
  /// Effectively the inverse of NullableObjectUtilExtension.jsify, dartify takes a JavaScript JSON-like value and recursively converts it to a Dart object, doing the following:
  Object? dartify();

  /// Whether this `JSAny?` is an `instanceof` the constructor that is defined by `constructorName`, which is looked up in the globalContext.
  ///
  /// If `constructorName` contains '.'s, the name is split into several parts in order to get the constructor. For example, `library1.JSClass` would involve fetching `library1` off of the globalContext, and then fetching `JSClass` off of `library1` to get the constructor.
  bool instanceOfString(String constructorName);

  /// Whether this `JSAny?` is an `instanceof` `constructor`.
  bool instanceof(JSFunction<Function> constructor);

  /// Whether the result of `typeof` on this `JSAny?` is `typeString`.
  bool typeofEquals(String typeString);

}
