import 'dart:io';

/// File system event for deletion of file system objects.
class FileSystemDeleteEvent extends FileSystemEvent {

  /// Constructs a new FileSystemDeleteEvent.
  FileSystemDeleteEvent(String path, bool isDirectory);

  /// Whether the file system object was a directory.
  ///
  /// The value will always be `false` for FileSystemDeleteEvent.
  bool isDirectory;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
