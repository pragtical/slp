import 'dart:mirrors';

/// A ParameterMirror reflects a Dart formal parameter declaration.
class ParameterMirror implements VariableMirror {

  /// Declared by `dart:mirrors`. Use `ParameterMirror();` on `ParameterMirror`.
  ParameterMirror();

  /// Returns the default value of an optional parameter.
  ///
  /// Returns an InstanceMirror on the (compile-time constant) default value for an optional parameter. If no default value is declared, it defaults to `null` and a mirror of `null` is returned.
  InstanceMirror? defaultValue;

  /// Returns `true` if the reflectee has explicitly declared a default value. Otherwise returns `false`.
  bool hasDefaultValue;

  /// Returns `true` if the reflectee is a named parameter. Otherwise returns `false`.
  bool isNamed;

  /// Returns `true` if the reflectee is an optional parameter. Otherwise returns `false`.
  bool isOptional;

  /// A mirror on the type of this parameter.
  TypeMirror type;

}
