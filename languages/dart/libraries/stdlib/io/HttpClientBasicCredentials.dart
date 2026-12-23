import 'dart:io';

/// Represents credentials for basic authentication.
///
/// See https://datatracker.ietf.org/doc/html/rfc7617
class HttpClientBasicCredentials implements HttpClientCredentials {

  /// Declared by `dart:io`. Use `HttpClientBasicCredentials(String username, String password);` on `HttpClientBasicCredentials`.
  HttpClientBasicCredentials(String username, String password);

}
