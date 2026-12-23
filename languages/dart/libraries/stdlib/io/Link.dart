import 'dart:io';

/// References to filesystem links.
class Link implements FileSystemEntity {

  /// Declared by `dart:io`. Use `Link.fromRawPath(Uint8List rawPath);` on `Link`.
  Link.fromRawPath(Uint8List rawPath);

  /// Creates a Link object.
  ///
  /// If path is a relative path, it will be interpreted relative to the current working directory (see Directory.current), when used.
  Link.fromUri(Uri uri);

  /// Creates a Link object.
  Link(String path);

  /// A Link instance whose path is the absolute path to this Link.
  ///
  /// The absolute path is computed by prefixing a relative path with the current working directory, or returning an absolute path unchanged.
  Link absolute;

  /// Creates a symbolic link in the file system.
  ///
  /// The created link will point to the path at `target`, whether that path exists or not.
  Future<Link> create(String target, { bool recursive = false, });

  /// Creates a symbolic link in the file system.
  ///
  /// The created link will point to the path at `target`, whether that path exists or not.
  void createSync(String target, { bool recursive = false, });

  /// Deletes this Link.
  ///
  /// If `recursive` is `false`:
  Future<FileSystemEntity> delete({ bool recursive = false, });

  /// Synchronously deletes this Link.
  ///
  /// If `recursive` is `false`:
  void deleteSync({ bool recursive = false, });

  /// Renames this link.
  ///
  /// Returns a `Future<Link>` that completes with a Link for the renamed link.
  Future<Link> rename(String newPath);

  /// Synchronously renames this link.
  ///
  /// Returns a Link instance for the renamed link.
  Link renameSync(String newPath);

  /// Resolves the path of a file system object relative to the current working directory.
  ///
  /// Resolves all symbolic links on the path and resolves all `..` and `.` path segments.
  Future<String> resolveSymbolicLinks();

  /// Resolves the path of a file system object relative to the current working directory.
  ///
  /// Resolves all symbolic links on the path and resolves all `..` and `.` path segments.
  String resolveSymbolicLinksSync();

  /// Gets the target of the link.
  ///
  /// Returns a future that completes with the path to the target.
  Future<String> target();

  /// Synchronously gets the target of the link.
  ///
  /// Returns the path to the target.
  String targetSync();

  /// Updates an existing link.
  ///
  /// Deletes the existing link at path and creates a new link to `target`, using create.
  Future<Link> update(String target);

  /// Synchronously updates an existing link.
  ///
  /// Deletes the existing link at path and uses createSync to create a new link to `target`. Throws PathNotFoundException if the original link does not exist or any FileSystemException that deleteSync or createSync can throw.
  void updateSync(String target);

}
