import 'dart:io';

/// Represents credentials for digest authentication.
///
/// Digest authentication is only supported for servers using the MD5 algorithm and quality of protection (qop) of either "none" or "auth".
class HttpClientDigestCredentials implements HttpClientCredentials {

  /// Declared by `dart:io`. Use `HttpClientDigestCredentials(String username, String password);` on `HttpClientDigestCredentials`.
  HttpClientDigestCredentials(String username, String password);

}
