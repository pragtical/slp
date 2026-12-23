import 'dart:mirrors';

/// A FunctionTypeMirror represents the type of a function in the Dart language.
class FunctionTypeMirror implements ClassMirror {

  /// Declared by `dart:mirrors`. Use `FunctionTypeMirror();` on `FunctionTypeMirror`.
  FunctionTypeMirror();

  /// A mirror on the `call` method for the reflectee.
  MethodMirror callMethod;

  /// Returns a list of the parameter types of the reflectee.
  List<ParameterMirror> parameters;

  /// Returns the return type of the reflectee.
  TypeMirror returnType;

}
