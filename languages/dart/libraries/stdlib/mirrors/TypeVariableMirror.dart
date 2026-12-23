import 'dart:mirrors';

/// A TypeVariableMirror represents a type parameter of a generic type.
class TypeVariableMirror extends TypeMirror {

  /// Declared by `dart:mirrors`. Use `TypeVariableMirror();` on `TypeVariableMirror`.
  TypeVariableMirror();

  /// Is the reflectee static?
  ///
  /// For the purposes of the mirrors library, type variables are considered non-static.
  bool isStatic;

  /// Whether `other` is a TypeVariableMirror on the same type variable as this mirror.
  ///
  /// The equality holds if and only if
  bool operator ==(Object other);

  /// A mirror on the type that is the upper bound of this type variable.
  TypeMirror upperBound;

}
