import 'dart:html';

/// Use `FileEntry` from `dart:html` as a class type.
class FileEntry extends Entry {

  /// Declared by `dart:html`. Use `Future<FileWriter> createWriter();` on `FileEntry`.
  Future<FileWriter> createWriter();

  /// Declared by `dart:html`. Use `Future<File> file();` on `FileEntry`.
  Future<File> file();

}
