import 'dart:io';

/// The type of object a standard IO stream can be attached to.
class StdioType {

  /// Declared by `dart:io`. Use `static const StdioType file;` on `StdioType`.
  static const StdioType file;

  /// Declared by `dart:io`. Use `String name;` on `StdioType`.
  String name;

  /// Declared by `dart:io`. Use `static const StdioType other;` on `StdioType`.
  static const StdioType other;

  /// Declared by `dart:io`. Use `static const StdioType pipe;` on `StdioType`.
  static const StdioType pipe;

  /// Declared by `dart:io`. Use `static const StdioType terminal;` on `StdioType`.
  static const StdioType terminal;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
