import 'dart:io';

/// Information about an HttpRequest, HttpResponse, HttpClientRequest, or HttpClientResponse connection.
class HttpConnectionInfo {

  /// Declared by `dart:io`. Use `int localPort;` on `HttpConnectionInfo`.
  int localPort;

  /// Declared by `dart:io`. Use `InternetAddress remoteAddress;` on `HttpConnectionInfo`.
  InternetAddress remoteAddress;

  /// Declared by `dart:io`. Use `int remotePort;` on `HttpConnectionInfo`.
  int remotePort;

}
