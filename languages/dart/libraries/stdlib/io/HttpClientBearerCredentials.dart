import 'dart:io';

/// Represents credentials for bearer token authentication.
///
/// See https://datatracker.ietf.org/doc/html/rfc6750
class HttpClientBearerCredentials implements HttpClientCredentials {

  /// Declared by `dart:io`. Use `HttpClientBearerCredentials(String token);` on `HttpClientBearerCredentials`.
  HttpClientBearerCredentials(String token);

}
