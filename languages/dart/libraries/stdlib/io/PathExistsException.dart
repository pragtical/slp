import 'dart:io';

/// Exception thrown when a file operation fails because the target path already exists.
///
/// Available since Dart 2.19.
class PathExistsException extends FileSystemException {

  /// Declared by `dart:io`. Use `PathExistsException(String path, OSError osError, [ String message = "" ]);` on `PathExistsException`.
  PathExistsException(String path, OSError osError, [ String message = "" ]);

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
