import 'dart:mirrors';

/// A LibraryMirror reflects a Dart language library, providing access to the variables, functions, and classes of the library.
class LibraryMirror implements DeclarationMirror, ObjectMirror {

  /// Declared by `dart:mirrors`. Use `LibraryMirror();` on `LibraryMirror`.
  LibraryMirror();

  /// Returns an immutable map of the declarations actually given in the library.
  ///
  /// This map includes all regular methods, getters, setters, fields, classes and typedefs actually declared in the library. The map is keyed by the simple names of the declarations.
  Map<Symbol, DeclarationMirror> declarations;

  /// Returns a list of the imports and exports in this library;
  List<LibraryDependencyMirror> libraryDependencies;

  /// Whether this mirror is equal to `other`.
  ///
  /// The equality holds if and only if
  bool operator ==(Object other);

  /// The absolute uri of the library.
  Uri uri;

}
