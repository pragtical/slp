import 'dart:io';

/// A reference to a directory (or folder) on the file system.
///
/// A Directory is an object holding a path on which operations can be performed. The path to the directory can be absolute or relative. It allows access to the parent directory, since it is a FileSystemEntity.
class Directory implements FileSystemEntity {

  /// Declared by `dart:io`. Use `Directory.fromRawPath(Uint8List path);` on `Directory`.
  Directory.fromRawPath(Uint8List path);

  /// Create a Directory from a URI.
  ///
  /// If `uri` cannot reference a directory this throws UnsupportedError.
  Directory.fromUri(Uri uri);

  /// Creates a Directory object.
  ///
  /// If `path` is a relative path, it will be interpreted relative to the current working directory (see Directory.current), when used.
  Directory(String path);

  /// A Directory whose path is the absolute path of this Directory.
  ///
  /// The absolute path is computed by prefixing a relative path with the current working directory, or by returning an absolute path unchanged.
  Directory absolute;

  /// Creates the directory if it doesn't exist.
  ///
  /// If `recursive` is false, only the last directory in the path is created. If `recursive` is true, all non-existing path components are created. If the directory already exists nothing is done.
  Future<Directory> create({ bool recursive = false, });

  /// Synchronously creates the directory if it doesn't exist.
  ///
  /// If `recursive` is false, only the last directory in the path is created. If `recursive` is true, all non-existing path components are created. If the directory already exists nothing is done.
  void createSync({ bool recursive = false, });

  /// Creates a temporary directory in this directory.
  ///
  /// Additional random characters are appended to `prefix` to produce a unique directory name. If `prefix` is missing or null, the empty string is used as `prefix`.
  Future<Directory> createTemp([ String? prefix ]);

  /// Synchronously creates a temporary directory in this directory.
  ///
  /// Additional random characters are appended to `prefix` to produce a unique directory name. If `prefix` is missing or null, the empty string is used as `prefix`.
  Directory createTempSync([ String? prefix ]);

  /// Creates a directory object pointing to the current working directory.
  Directory current;

  /// Deletes this Directory.
  ///
  /// If `recursive` is `false`:
  Future<FileSystemEntity> delete({ bool recursive = false, });

  /// Synchronously deletes this Directory.
  ///
  /// If `recursive` is `false`:
  void deleteSync({ bool recursive = false, });

  /// Lists the sub-directories and files of this Directory.
  ///
  /// Optionally recurses into sub-directories.
  Stream<FileSystemEntity> list({ bool recursive = false, bool followLinks = true, });

  /// Lists the sub-directories and files of this Directory. Optionally recurses into sub-directories.
  ///
  /// If `followLinks` is `false`, then any symbolic links found are reported as Link objects, rather than as directories or files, and are not recursed into.
  List<FileSystemEntity> listSync({ bool recursive = false, bool followLinks = true, });

  /// Gets the path of this directory.
  String path;

  /// Renames this directory.
  ///
  /// Returns a `Future<Directory>` that completes with a Directory for the renamed directory.
  Future<Directory> rename(String newPath);

  /// Synchronously renames this directory.
  ///
  /// Returns a Directory for the renamed directory.
  Directory renameSync(String newPath);

  /// Resolves the path of a file system object relative to the current working directory.
  ///
  /// Resolves all symbolic links on the path and resolves all `..` and `.` path segments.
  Future<String> resolveSymbolicLinks();

  /// Resolves the path of a file system object relative to the current working directory.
  ///
  /// Resolves all symbolic links on the path and resolves all `..` and `.` path segments.
  String resolveSymbolicLinksSync();

  /// The system temp directory.
  ///
  /// This is the directory provided by the operating system for creating temporary files and directories in. The location of the system temporary directory is platform-dependent, and may be controlled by an environment variable on some platforms.
  Directory systemTemp;

  /// Returns a human readable representation of this Directory.
  String toString();

  /// A Uri representing the directory's location.
  ///
  /// The URI's scheme is always "file" if the entity's path is absolute, otherwise the scheme will be empty and the URI relative. The URI's path always ends in a slash ('/').
  Uri uri;

}
