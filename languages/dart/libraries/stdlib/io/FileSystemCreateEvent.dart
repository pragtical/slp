import 'dart:io';

/// File system event for newly created file system objects.
class FileSystemCreateEvent extends FileSystemEvent {

  /// Constructs a new FileSystemCreateEvent.
  FileSystemCreateEvent(String path, bool isDirectory);

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
