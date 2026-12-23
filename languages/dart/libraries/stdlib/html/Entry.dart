import 'dart:html';

/// Use `Entry` from `dart:html` as a class type.
class Entry {

  /// Declared by `dart:html`. Use `Future<Entry> copyTo(DirectoryEntry parent, { String? name, });` on `Entry`.
  Future<Entry> copyTo(DirectoryEntry parent, { String? name, });

  /// Declared by `dart:html`. Use `FileSystem? filesystem;` on `Entry`.
  FileSystem? filesystem;

  /// Declared by `dart:html`. Use `String? fullPath;` on `Entry`.
  String? fullPath;

  /// Declared by `dart:html`. Use `Future<Metadata> getMetadata();` on `Entry`.
  Future<Metadata> getMetadata();

  /// Declared by `dart:html`. Use `Future<Entry> getParent();` on `Entry`.
  Future<Entry> getParent();

  /// Declared by `dart:html`. Use `bool? isDirectory;` on `Entry`.
  bool? isDirectory;

  /// Declared by `dart:html`. Use `bool? isFile;` on `Entry`.
  bool? isFile;

  /// Declared by `dart:html`. Use `Future<Entry> moveTo(DirectoryEntry parent, { String? name, });` on `Entry`.
  Future<Entry> moveTo(DirectoryEntry parent, { String? name, });

  /// Declared by `dart:html`. Use `String? name;` on `Entry`.
  String? name;

  /// Declared by `dart:html`. Use `Future remove();` on `Entry`.
  Future remove();

  /// Declared by `dart:html`. Use `String toUrl();` on `Entry`.
  String toUrl();

}
