import 'dart:mirrors';

/// A VariableMirror reflects a Dart language variable declaration.
class VariableMirror implements DeclarationMirror {

  /// Declared by `dart:mirrors`. Use `VariableMirror();` on `VariableMirror`.
  VariableMirror();

  /// Returns `true` if the reflectee is declared `const`. Otherwise returns `false`.
  bool isConst;

  /// Is the reflectee an extension member?
  bool isExtensionMember;

  /// Is the reflectee an extension type member?
  bool isExtensionTypeMember;

  /// Returns `true` if the reflectee is a final variable. Otherwise returns `false`.
  bool isFinal;

  /// Returns `true` if the reflectee is a static variable. Otherwise returns `false`.
  ///
  /// For the purposes of the mirror library, top-level variables are implicitly declared static.
  bool isStatic;

  /// Whether this mirror is equal to `other`.
  ///
  /// The equality holds if and only if
  bool operator ==(Object other);

  /// Returns a mirror on the type of the reflectee.
  TypeMirror type;

}
