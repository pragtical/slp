import 'dart:io';

/// The common superclass of File, Directory, and Link.
///
/// FileSystemEntity objects are returned from directory listing operations. To determine whether a FileSystemEntity is a File, a Directory, or a Link perform a type check:
class FileSystemEntity {

  /// Declared by `dart:io`. Use `FileSystemEntity();` on `FileSystemEntity`.
  FileSystemEntity();

  /// A FileSystemEntity whose path is the absolute path of path.
  ///
  /// The type of the returned instance is the same as the type of this entity.
  FileSystemEntity absolute;

  /// Deletes this FileSystemEntity.
  ///
  /// The exact details vary according to the FileSystemEntity:
  Future<FileSystemEntity> delete({ bool recursive = false, });

  /// Synchronously deletes this FileSystemEntity.
  ///
  /// The exact details vary according to the FileSystemEntity:
  void deleteSync({ bool recursive = false, });

  /// Checks whether the file system entity with this path exists.
  ///
  /// Returns a `Future<bool>` that completes with the result.
  Future<bool> exists();

  /// Synchronously checks whether the file system entity with this path exists.
  ///
  /// Since FileSystemEntity is abstract, every FileSystemEntity object is actually an instance of one of the subclasses File, Directory, and Link. Calling existsSync on an instance of one of these subclasses checks whether the object exists in the file system object exists and is of the correct type (file, directory, or link). To check whether a path points to an object on the file system, regardless of the object's type, use the typeSync static method.
  bool existsSync();

  /// Checks whether two paths refer to the same object in the file system.
  ///
  /// Returns a `Future<bool>` that completes with the result.
  static Future<bool> identical(String path1, String path2);

  /// Synchronously checks whether two paths refer to the same object in the file system.
  ///
  /// Comparing a link to its target returns `false`, as does comparing two links that point to the same target. To check the target of a link, use Link.target explicitly to fetch it. Directory links appearing inside a path are followed, though, to find the file system object.
  static bool identicalSync(String path1, String path2);

  /// Whether this object's path is absolute.
  ///
  /// An absolute path is independent of the current working directory (Directory.current). A non-absolute path must be interpreted relative to the current working directory.
  bool isAbsolute;

  /// Whether `path` refers to a directory.
  ///
  /// Checks whether `type(path)` returns FileSystemEntityType.directory.
  static Future<bool> isDirectory(String path);

  /// Synchronously checks whether `path` refers to a directory.
  ///
  /// Checks whether `typeSync(path)` returns FileSystemEntityType.directory.
  static bool isDirectorySync(String path);

  /// Whether `path` refers to a file.
  ///
  /// Checks whether `type(path)` returns FileSystemEntityType.file.
  static Future<bool> isFile(String path);

  /// Synchronously checks whether `path` refers to a file.
  ///
  /// Checks whether `typeSync(path)` returns FileSystemEntityType.file.
  static bool isFileSync(String path);

  /// Whether `path` refers to a link.
  ///
  /// Checks whether `type(path, followLinks: false)` returns FileSystemEntityType.link.
  static Future<bool> isLink(String path);

  /// Synchronously checks whether `path` refers to a link.
  ///
  /// Checks whether `typeSync(path, followLinks: false)` returns FileSystemEntityType.link.
  static bool isLinkSync(String path);

  /// Test if watch is supported on the current system.
  ///
  /// OS X 10.6 and below is not supported.
  bool isWatchSupported;

  /// The parent directory of this entity.
  Directory parent;

  /// The parent path of a path.
  ///
  /// Finds the final path component of a path, using the platform's path separator to split the path, and returns the prefix up to that part.
  static String parentOf(String path);

  /// Declared by `dart:io`. Use `String path;` on `FileSystemEntity`.
  String path;

  /// Renames this file system entity.
  ///
  /// Returns a `Future<FileSystemEntity>` that completes with a FileSystemEntity instance for the renamed file system entity.
  Future<FileSystemEntity> rename(String newPath);

  /// Synchronously renames this file system entity.
  ///
  /// Returns a FileSystemEntity instance for the renamed entity.
  FileSystemEntity renameSync(String newPath);

  /// Resolves the path of a file system object relative to the current working directory.
  ///
  /// Resolves all symbolic links on the path and resolves all `..` and `.` path segments.
  Future<String> resolveSymbolicLinks();

  /// Resolves the path of a file system object relative to the current working directory.
  ///
  /// Resolves all symbolic links on the path and resolves all `..` and `.` path segments.
  String resolveSymbolicLinksSync();

  /// Calls the operating system's `stat()` function on path.
  ///
  /// Identical to `FileStat.stat(this.path)`.
  Future<FileStat> stat();

  /// Synchronously calls the operating system's `stat()` function on path.
  ///
  /// Identical to `FileStat.statSync(this.path)`.
  FileStat statSync();

  /// Finds the type of file system object that a path points to.
  ///
  /// Returns a `Future<FileSystemEntityType>` that completes with the same results as typeSync.
  static Future<FileSystemEntityType> type(String path, { bool followLinks = true, });

  /// Synchronously finds the type of file system object that a path points to.
  ///
  /// Returns FileSystemEntityType.notFound if `path` does not point to a file system object or if any other error occurs in looking up the path.
  static FileSystemEntityType typeSync(String path, { bool followLinks = true, });

  /// A Uri representing the file system entity's location.
  ///
  /// The returned URI's scheme is always "file" if the entity's path is absolute, otherwise the scheme will be empty and the URI relative.
  Uri uri;

  /// Start watching the FileSystemEntity for changes.
  ///
  /// The implementation uses platform-dependent event-based APIs for receiving file-system notifications, thus behavior depends on the platform.
  Stream<FileSystemEvent> watch({ int events = FileSystemEvent.all, bool recursive = false, });

}
