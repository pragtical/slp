import 'dart:io';

/// File system event for moving of file system objects.
class FileSystemMoveEvent extends FileSystemEvent {

  /// Constructs a new FileSystemMoveEvent.
  FileSystemMoveEvent(String path, bool isDirectory, String? destination);

  /// The destination path of the file being moved.
  ///
  /// The destination is `null` if the underlying implementation is unable to identify the destination of the moved file.
  String? destination;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
