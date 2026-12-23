import 'dart:io';

/// The modes in which a File can be opened.
class FileMode {

  /// Mode for opening a file for reading and writing to the end of it. The file is created if it does not already exist.
  static const FileMode append;

  /// The mode for opening a file only for reading.
  static const FileMode read;

  /// Mode for opening a file for reading and writing. The file is overwritten if it already exists. The file is created if it does not already exist.
  static const FileMode write;

  /// Mode for opening a file for writing only. The file is overwritten if it already exists. The file is created if it does not already exist.
  static const FileMode writeOnly;

  /// Mode for opening a file for writing only to the end of it. The file is created if it does not already exist.
  static const FileMode writeOnlyAppend;

}
