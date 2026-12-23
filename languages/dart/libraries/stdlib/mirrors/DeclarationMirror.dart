import 'dart:mirrors';

/// A DeclarationMirror reflects some entity declared in a Dart program.
class DeclarationMirror implements Mirror {

  /// Declared by `dart:mirrors`. Use `DeclarationMirror();` on `DeclarationMirror`.
  DeclarationMirror();

  /// Whether this declaration is library private.
  ///
  /// Always returns `false` for a library declaration, otherwise returns `true` if the declaration's name starts with an underscore character (`_`), and `false` if it doesn't.
  bool isPrivate;

  /// Whether this declaration is top-level.
  ///
  /// A declaration is considered top-level if its owner is a LibraryMirror.
  bool isTopLevel;

  /// The source location of this Dart language entity, or `null` if the entity is synthetic.
  ///
  /// If the reflectee is a variable, the returned location gives the position of the variable name at its point of declaration.
  SourceLocation? location;

  /// A list of the metadata associated with this declaration.
  ///
  /// Let D be the declaration this mirror reflects. If D is decorated with annotations A1, ..., An where n > 0, then for each annotation Ai associated with D, 1 <= i <= n, let ci be the constant object specified by Ai. Then this method returns a list whose members are instance mirrors on c1, ..., cn. If no annotations are associated with D, then an empty list is returned.
  List<InstanceMirror> metadata;

  /// A mirror on the owner of this Dart language entity.
  ///
  /// The owner is the declaration immediately surrounding the reflectee:
  DeclarationMirror? owner;

  /// The fully-qualified name for this Dart language entity.
  ///
  /// This name is qualified by the name of the owner. For instance, the qualified name of a method 'method' in class 'Class' in library 'library' is 'library.Class.method'.
  Symbol qualifiedName;

  /// The simple name for this Dart language entity.
  ///
  /// The simple name is in most cases the identifier name of the entity, such as 'myMethod' for a method, `void myMethod() {...}` or 'mylibrary' for a `library 'mylibrary';` declaration.
  Symbol simpleName;

}
