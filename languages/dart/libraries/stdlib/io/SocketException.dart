import 'dart:io';

/// Exception thrown when a socket operation fails.
class SocketException implements IOException {

  /// Creates an exception reporting that a socket was used after it was closed.
  SocketException.closed();

  /// Creates a SocketException with the provided values.
  SocketException(String message, { OSError? osError, InternetAddress? address, int? port, });

  /// The address of the socket giving rise to the exception.
  ///
  /// This is either the source or destination address of a socket, or it can be `null` if no socket end-point was involved in the cause of the exception.
  InternetAddress? address;

  /// Description of the error.
  String message;

  /// The underlying OS error.
  ///
  /// If this exception is not thrown due to an OS error, the value is `null`.
  OSError? osError;

  /// The port of the socket giving rise to the exception.
  ///
  /// This is either the source or destination address of a socket, or it can be `null` if no socket end-point was involved in the cause of the exception.
  int? port;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
