import 'dart:io';

/// An Exception holding information about an error from the operating system.
class OSError implements Exception {

  /// Creates an OSError object from a message and an errorCode.
  OSError([ String message = "", int errorCode = noErrorCode ]);

  /// Error code supplied by the operating system.
  ///
  /// Will have the value OSError.noErrorCode if there is no error code associated with the error.
  int errorCode;

  /// Error message supplied by the operating system. This will be empty if no message is associated with the error.
  String message;

  /// Constant used to indicate that no OS error code is available.
  static const int noErrorCode;

  /// Converts an OSError object to a string representation.
  String toString();

}
