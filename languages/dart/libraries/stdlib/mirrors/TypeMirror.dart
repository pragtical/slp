import 'dart:mirrors';

/// A TypeMirror reflects a Dart language class, typedef, function type or type variable.
class TypeMirror implements DeclarationMirror {

  /// Declared by `dart:mirrors`. Use `TypeMirror();` on `TypeMirror`.
  TypeMirror();

  /// Returns true if this mirror reflects dynamic, a non-generic class or typedef, or an instantiated generic class or typedef in the current isolate. Otherwise, returns false.
  bool hasReflectedType;

  /// Checks the assignability relationship, denoted by `<=>` in the language specification.
  ///
  /// This is the type relationship tested on assignment in checked mode.
  bool isAssignableTo(TypeMirror other);

  /// Is this the original declaration of this type?
  ///
  /// For most classes, they are their own original declaration. For generic classes, however, there is a distinction between the original class declaration, which has unbound type variables, and the instantiations of generic classes, which have bound type variables.
  bool isOriginalDeclaration;

  /// Checks the subtype relationship, denoted by `<:` in the language specification.
  ///
  /// This is the type relationship used in `is` test checks.
  bool isSubtypeOf(TypeMirror other);

  /// A mirror on the original declaration of this type.
  ///
  /// For most classes, they are their own original declaration. For generic classes, however, there is a distinction between the original class declaration, which has unbound type variables, and the instantiations of generic classes, which have bound type variables.
  TypeMirror originalDeclaration;

  /// If `hasReflectedType` returns true, returns the corresponding Type. Otherwise, an UnsupportedError is thrown.
  Type reflectedType;

  /// An immutable list with mirrors for all type arguments for this type.
  ///
  /// If the reflectee is an invocation of a generic class, the type arguments are the bindings of its type parameters. If the reflectee is the original declaration of a generic, it has no type arguments and this method returns an empty list. If the reflectee is not generic, then it has no type arguments and this method returns an empty list.
  List<TypeMirror> typeArguments;

  /// An immutable list with mirrors for all type variables for this type.
  ///
  /// If this type is a generic declaration or an invocation of a generic declaration, the returned list contains mirrors on the type variables declared in the original declaration. Otherwise, the returned list is empty.
  List<TypeVariableMirror> typeVariables;

}
