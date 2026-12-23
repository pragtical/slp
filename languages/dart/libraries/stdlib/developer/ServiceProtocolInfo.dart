import 'dart:developer';

/// Service protocol is the protocol that a client like the Observatory could use to access the services provided by the Dart VM for debugging and inspecting Dart programs. This class encapsulates the version number and Uri for accessing this service.
class ServiceProtocolInfo {

  /// Declared by `dart:developer`. Use `ServiceProtocolInfo(Uri? serverUri);` on `ServiceProtocolInfo`.
  ServiceProtocolInfo(Uri? serverUri);

  /// The major version of the protocol. If the running Dart environment does not support the service protocol, this is 0.
  int majorVersion;

  /// The minor version of the protocol. If the running Dart environment does not support the service protocol, this is 0.
  int minorVersion;

  /// The Uri to connect to the debugger client hosted by the service. If the web server is not running, this will be null.
  Uri? serverUri;

  /// The Uri to connect to the service via web socket. If the web server is not running, this will be null.
  Uri? serverWebSocketUri;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
