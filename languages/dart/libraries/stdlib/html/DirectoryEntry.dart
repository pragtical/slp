import 'dart:html';

/// Use `DirectoryEntry` from `dart:html` as a class type.
class DirectoryEntry extends Entry {

  /// Create a new directory with the specified `path`. If `exclusive` is true, the returned Future will complete with an error if a directory already exists with the specified `path`.
  Future<Entry> createDirectory(String path, { bool exclusive = false, });

  /// Create a new file with the specified `path`. If `exclusive` is true, the returned Future will complete with an error if a file already exists at the specified `path`.
  Future<Entry> createFile(String path, { bool exclusive = false, });

  /// Declared by `dart:html`. Use `DirectoryReader createReader();` on `DirectoryEntry`.
  DirectoryReader createReader();

  /// Retrieve an already existing directory entry. The returned future will result in an error if a directory at `path` does not exist or if the item at `path` is not a directory.
  Future<Entry> getDirectory(String path);

  /// Retrieve an already existing file entry. The returned future will result in an error if a file at `path` does not exist or if the item at `path` is not a file.
  Future<Entry> getFile(String path);

  /// Declared by `dart:html`. Use `Future removeRecursively();` on `DirectoryEntry`.
  Future removeRecursively();

}
