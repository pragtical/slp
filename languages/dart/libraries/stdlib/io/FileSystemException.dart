import 'dart:io';

/// Exception thrown when a file operation fails.
class FileSystemException implements IOException {

  /// Creates a new file system exception with optional parts.
  ///
  /// Creates an exception with FileSystemException.message, FileSystemException.path and FileSystemException.osError values take from the optional parameters of the same name.
  FileSystemException([ String message = "", String? path = "", OSError? osError ]);

  /// Message describing the error.
  ///
  /// The message does not include any detailed information from the underlying OS error. Check osError for that information.
  String message;

  /// The underlying OS error.
  ///
  /// Can be `null` if the exception is not raised due to an OS error.
  OSError? osError;

  /// The file system path on which the error occurred.
  ///
  /// Can be `null` if the exception does not relate directly to a file system path.
  String? path;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
