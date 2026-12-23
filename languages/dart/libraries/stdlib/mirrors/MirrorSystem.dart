import 'dart:mirrors';

/// A MirrorSystem is the main interface used to reflect on a set of associated libraries.
///
/// At runtime each running isolate has a distinct MirrorSystem.
class MirrorSystem {

  /// Declared by `dart:mirrors`. Use `MirrorSystem();` on `MirrorSystem`.
  MirrorSystem();

  /// A mirror on the `dynamic` type.
  TypeMirror dynamicType;

  /// Returns the unique library named `libraryName` if it exists.
  ///
  /// If no unique library exists, an error is thrown.
  LibraryMirror findLibrary(Symbol libraryName);

  /// Returns the name of `symbol`.
  static String getName(Symbol symbol);

  /// Returns a symbol for `name`.
  ///
  /// If `library` is not a LibraryMirror or if `name` is a private identifier and `library` is `null`, throws an ArgumentError. If `name` is a private identifier, the symbol returned is with respect to `library`.
  static Symbol getSymbol(String name, [ LibraryMirror? library ]);

  /// A mirror on the isolate associated with this MirrorSystem.
  ///
  /// This may be null if this mirror system is not running.
  IsolateMirror isolate;

  /// All libraries known to the mirror system, indexed by their URI.
  ///
  /// Returns an unmodifiable map of the libraries with LibraryMirror.uri as keys.
  Map<Uri, LibraryMirror> libraries;

  /// A mirror on the `Never` type.
  TypeMirror neverType;

  /// A mirror on the `void` type.
  TypeMirror voidType;

}
