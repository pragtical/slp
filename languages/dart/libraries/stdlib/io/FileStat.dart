import 'dart:io';

/// The result of calling the POSIX `stat()` function on a file system object.
///
/// This is an immutable object, representing the snapshotted values returned by the `stat()` call.
class FileStat {

  /// The time of the last access to the data of the file system object.
  ///
  /// On Windows platforms, this may have 1 day granularity, and be out of date by an hour.
  DateTime accessed;

  /// The time of the last change to the data or metadata of the file system object.
  ///
  /// On Windows platforms, this is instead the file creation time.
  DateTime changed;

  /// The mode of the file system object.
  ///
  /// Permissions are encoded in the lower 16 bits of this number, and can be decoded using the modeString getter.
  int mode;

  /// The mode value as a human-readable string.
  ///
  /// The string is in the format "rwxrwxrwx", reflecting the user, group, and world permissions to read, write, and execute the file system object, with "-" replacing the letter for missing permissions. Extra permission bits may be represented by prepending "(suid)", "(guid)", and/or "(sticky)" to the mode string.
  String modeString();

  /// The time of the last change to the data of the file system object.
  DateTime modified;

  /// The size of the file system object.
  int size;

  /// Asynchronously calls the operating system's `stat()` function (or equivalent) on `path`.
  ///
  /// If `path` is a symbolic link then it is resolved and results for the resulting file are returned.
  static Future<FileStat> stat(String path);

  /// Calls the operating system's `stat()` function (or equivalent) on `path`.
  ///
  /// If `path` is a symbolic link then it is resolved and results for the resulting file are returned.
  static FileStat statSync(String path);

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// The type of the underlying file system object.
  ///
  /// FileSystemEntityType.notFound if stat or statSync failed.
  FileSystemEntityType type;

}
