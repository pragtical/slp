import 'dart:mirrors';

/// A mirror on an import or export declaration.
class LibraryDependencyMirror implements Mirror {

  /// Declared by `dart:mirrors`. Use `LibraryDependencyMirror();` on `LibraryDependencyMirror`.
  LibraryDependencyMirror();

  /// Returns the list of show/hide combinators on the import/export declaration.
  List<CombinatorMirror> combinators;

  /// Returns true iff this dependency is a deferred import. Otherwise returns false.
  bool isDeferred;

  /// Is `true` if this dependency is an export.
  bool isExport;

  /// Is `true` if this dependency is an import.
  bool isImport;

  /// Returns a future that completes with a library mirror on the library being imported or exported when it is loaded, and initiates a load of that library if it is not loaded.
  Future<LibraryMirror> loadLibrary();

  /// Returns the source location for this import/export declaration.
  SourceLocation? location;

  /// Declared by `dart:mirrors`. Use `List<InstanceMirror> metadata;` on `LibraryDependencyMirror`.
  List<InstanceMirror> metadata;

  /// Returns the prefix if this is a prefixed import and `null` otherwise.
  Symbol? prefix;

  /// Returns the library mirror of the library that imports or exports the targetLibrary.
  LibraryMirror sourceLibrary;

  /// Returns the library mirror of the library that is imported or exported, or null if the library is not loaded.
  LibraryMirror? targetLibrary;

}
