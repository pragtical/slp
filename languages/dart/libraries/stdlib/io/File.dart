import 'dart:io';

/// A reference to a file on the file system.
///
/// A `File` holds a path on which operations can be performed. You can get the parent directory of the file using parent, a property inherited from FileSystemEntity.
class File implements FileSystemEntity {

  /// Creates a File object from a raw path.
  ///
  /// A raw path is a sequence of bytes, as paths are represented by the OS.
  File.fromRawPath(Uint8List rawPath);

  /// Create a File object from a URI.
  ///
  /// If `uri` cannot reference a file this throws UnsupportedError.
  File.fromUri(Uri uri);

  /// Creates a File object.
  ///
  /// If `path` is a relative path, it will be interpreted relative to the current working directory (see Directory.current), when used.
  File(String path);

  /// A File with the absolute path of path.
  ///
  /// The absolute path is computed by prefixing a relative path with the current working directory, or returning an absolute path unchanged.
  File absolute;

  /// Copies this file.
  ///
  /// If `newPath` is a relative path, it is resolved against the current working directory (Directory.current).
  Future<File> copy(String newPath);

  /// Synchronously copies this file.
  ///
  /// If `newPath` is a relative path, it is resolved against the current working directory (Directory.current).
  File copySync(String newPath);

  /// Creates the file.
  ///
  /// Returns a `Future<File>` that completes with the file when it has been created.
  Future<File> create({ bool recursive = false, bool exclusive = false, });

  /// Synchronously creates the file.
  ///
  /// If `recursive` is `false`, the default, the file is created only if all directories in its path already exist. If `recursive` is `true`, all non-existing parent paths are created first.
  void createSync({ bool recursive = false, bool exclusive = false, });

  /// Deletes this File.
  ///
  /// If `recursive` is `false`:
  Future<FileSystemEntity> delete({ bool recursive = false, });

  /// Synchronously deletes this File.
  ///
  /// If `recursive` is `false`:
  void deleteSync({ bool recursive = false, });

  /// The last-accessed time of the file.
  ///
  /// Returns a `Future<DateTime>` that completes with the date and time when the file was last accessed, if the information is available.
  Future<DateTime> lastAccessed();

  /// The last-accessed time of the file.
  ///
  /// Returns the date and time when the file was last accessed, if the information is available. Blocks until the information can be returned or it is determined that the information is not available.
  DateTime lastAccessedSync();

  /// Get the last-modified time of the file.
  ///
  /// Returns a `Future<DateTime>` that completes with the date and time when the file was last modified, if the information is available.
  Future<DateTime> lastModified();

  /// Get the last-modified time of the file.
  ///
  /// Returns the date and time when the file was last modified, if the information is available. Blocks until the information can be returned or it is determined that the information is not available.
  DateTime lastModifiedSync();

  /// The length of the file.
  ///
  /// Returns a `Future<int>` that completes with the length in bytes.
  Future<int> length();

  /// The length of the file provided synchronously.
  ///
  /// Throws a FileSystemException if the operation fails.
  int lengthSync();

  /// Opens the file for random access operations.
  ///
  /// Returns a `Future<RandomAccessFile>` that completes with the opened random access file. RandomAccessFiles must be closed using the RandomAccessFile.close method.
  Future<RandomAccessFile> open({ FileMode mode = FileMode.read, });

  /// Creates a new independent Stream for the contents of this file.
  ///
  /// If `start` is present, the file will be read from byte-offset `start`. Otherwise from the beginning (index 0).
  Stream<List<int>> openRead([ int? start, int? end ]);

  /// Synchronously opens the file for random access operations.
  ///
  /// The result is a RandomAccessFile on which random access operations can be performed. Opened RandomAccessFiles must be closed using the RandomAccessFile.close method.
  RandomAccessFile openSync({ FileMode mode = FileMode.read, });

  /// Creates a new independent IOSink for the file.
  ///
  /// The IOSink must be closed when no longer used, to free system resources.
  IOSink openWrite({ FileMode mode = FileMode.write, Encoding encoding = utf8, });

  /// Get the path of the file.
  String path;

  /// Reads the entire file contents as a list of bytes.
  ///
  /// Returns a `Future<Uint8List>` that completes with the list of bytes that is the contents of the file.
  Future<Uint8List> readAsBytes();

  /// Synchronously reads the entire file contents as a list of bytes.
  ///
  /// Throws a FileSystemException if the operation fails.
  Uint8List readAsBytesSync();

  /// Reads the entire file contents as lines of text using the given Encoding.
  ///
  /// Returns a `Future<List<String>>` that completes with the lines once the file contents has been read.
  Future<List<String>> readAsLines({ Encoding encoding = utf8, });

  /// Synchronously reads the entire file contents as lines of text using the given Encoding.
  ///
  /// Throws a FileSystemException if the operation fails.
  List<String> readAsLinesSync({ Encoding encoding = utf8, });

  /// Reads the entire file contents as a string using the given Encoding.
  ///
  /// Returns a `Future<String>` that completes with the string once the file contents has been read.
  Future<String> readAsString({ Encoding encoding = utf8, });

  /// Synchronously reads the entire file contents as a string using the given Encoding.
  ///
  /// Throws a FileSystemException if the operation fails.
  String readAsStringSync({ Encoding encoding = utf8, });

  /// Renames this file.
  ///
  /// Returns a `Future<File>` that completes with a File for the renamed file.
  Future<File> rename(String newPath);

  /// Synchronously renames this file.
  ///
  /// Returns a File for the renamed file.
  File renameSync(String newPath);

  /// Modifies the time the file was last accessed.
  ///
  /// Returns a Future that completes once the operation has completed.
  Future setLastAccessed(DateTime time);

  /// Synchronously modifies the time the file was last accessed.
  ///
  /// Throws a FileSystemException if the time cannot be set.
  void setLastAccessedSync(DateTime time);

  /// Modifies the time the file was last modified.
  ///
  /// Returns a Future that completes once the operation has completed.
  Future setLastModified(DateTime time);

  /// Synchronously modifies the time the file was last modified.
  ///
  /// If the attributes cannot be set, throws a FileSystemException.
  void setLastModifiedSync(DateTime time);

  /// Writes a list of bytes to a file.
  ///
  /// Opens the file, writes the list of bytes to it, and closes the file. Returns a `Future<File>` that completes with this File object once the entire operation has completed.
  Future<File> writeAsBytes(List<int> bytes, { FileMode mode = FileMode.write, bool flush = false, });

  /// Synchronously writes a list of bytes to a file.
  ///
  /// Opens the file, writes the list of bytes to it and closes the file.
  void writeAsBytesSync(List<int> bytes, { FileMode mode = FileMode.write, bool flush = false, });

  /// Writes a string to a file.
  ///
  /// Opens the file, writes the string in the given encoding, and closes the file. Returns a `Future<File>` that completes with this File object once the entire operation has completed.
  Future<File> writeAsString(String contents, { FileMode mode = FileMode.write, Encoding encoding = utf8, bool flush = false, });

  /// Synchronously writes a string to a file.
  ///
  /// Opens the file, writes the string in the given encoding, and closes the file.
  void writeAsStringSync(String contents, { FileMode mode = FileMode.write, Encoding encoding = utf8, bool flush = false, });

}
