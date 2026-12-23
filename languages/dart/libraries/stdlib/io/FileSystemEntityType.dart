import 'dart:io';

/// The type of an entity on the file system, such as a file, directory, or link.
///
/// These constants are used by the FileSystemEntity class to indicate the object's type.
class FileSystemEntityType {

  /// Declared by `dart:io`. Use `static const FileSystemEntityType NOT_FOUND;` on `FileSystemEntityType`.
  static const FileSystemEntityType NOT_FOUND;

  /// Declared by `dart:io`. Use `static const FileSystemEntityType directory;` on `FileSystemEntityType`.
  static const FileSystemEntityType directory;

  /// Declared by `dart:io`. Use `static const FileSystemEntityType file;` on `FileSystemEntityType`.
  static const FileSystemEntityType file;

  /// Declared by `dart:io`. Use `static const FileSystemEntityType link;` on `FileSystemEntityType`.
  static const FileSystemEntityType link;

  /// Declared by `dart:io`. Use `static const FileSystemEntityType notFound;` on `FileSystemEntityType`.
  static const FileSystemEntityType notFound;

  /// Declared by `dart:io`. Use `static const FileSystemEntityType pipe;` on `FileSystemEntityType`.
  static const FileSystemEntityType pipe;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Declared by `dart:io`. Use `static const FileSystemEntityType unixDomainSock;` on `FileSystemEntityType`.
  static const FileSystemEntityType unixDomainSock;

}
