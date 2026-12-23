import 'dart:io';

/// File system event for modifications of file system objects.
class FileSystemModifyEvent extends FileSystemEvent {

  /// Constructs a new FileSystemModifyEvent.
  FileSystemModifyEvent(String path, bool isDirectory, bool contentChanged);

  /// If the content was changed and not only the attributes, contentChanged is `true`.
  bool contentChanged;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
