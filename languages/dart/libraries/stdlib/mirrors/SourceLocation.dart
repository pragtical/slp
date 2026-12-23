import 'dart:mirrors';

/// A SourceLocation describes the span of an entity in Dart source code.
class SourceLocation {

  /// Declared by `dart:mirrors`. Use `SourceLocation();` on `SourceLocation`.
  SourceLocation();

  /// The 1-based column number for this source location.
  ///
  /// A value of 0 means that the column number is unknown.
  int column;

  /// The 1-based line number for this source location.
  ///
  /// A value of 0 means that the line number is unknown.
  int line;

  /// Returns the URI where the source originated.
  Uri sourceUri;

}
