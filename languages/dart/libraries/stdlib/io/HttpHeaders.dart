import 'dart:io';

/// Headers for HTTP requests and responses.
///
/// In some situations, headers are immutable:
class HttpHeaders {

  /// Declared by `dart:io`. Use `static const String acceptCharsetHeader;` on `HttpHeaders`.
  static const String acceptCharsetHeader;

  /// Declared by `dart:io`. Use `static const String acceptEncodingHeader;` on `HttpHeaders`.
  static const String acceptEncodingHeader;

  /// Declared by `dart:io`. Use `static const String acceptHeader;` on `HttpHeaders`.
  static const String acceptHeader;

  /// Declared by `dart:io`. Use `static const String acceptLanguageHeader;` on `HttpHeaders`.
  static const String acceptLanguageHeader;

  /// Declared by `dart:io`. Use `static const String acceptRangesHeader;` on `HttpHeaders`.
  static const String acceptRangesHeader;

  /// Available since Dart 2.14.
  static const String accessControlAllowCredentialsHeader;

  /// Available since Dart 2.14.
  static const String accessControlAllowHeadersHeader;

  /// Available since Dart 2.14.
  static const String accessControlAllowMethodsHeader;

  /// Available since Dart 2.14.
  static const String accessControlAllowOriginHeader;

  /// Available since Dart 2.14.
  static const String accessControlExposeHeadersHeader;

  /// Available since Dart 2.14.
  static const String accessControlMaxAgeHeader;

  /// Available since Dart 2.14.
  static const String accessControlRequestHeadersHeader;

  /// Available since Dart 2.14.
  static const String accessControlRequestMethodHeader;

  /// Adds a header value.
  ///
  /// The header named `name` will have a string value derived from `value` added to its list of values.
  void add(String name, Object value, { bool preserveHeaderCase = false, });

  /// Declared by `dart:io`. Use `static const String ageHeader;` on `HttpHeaders`.
  static const String ageHeader;

  /// Declared by `dart:io`. Use `static const String allowHeader;` on `HttpHeaders`.
  static const String allowHeader;

  /// Declared by `dart:io`. Use `static const String authorizationHeader;` on `HttpHeaders`.
  static const String authorizationHeader;

  /// Declared by `dart:io`. Use `static const String cacheControlHeader;` on `HttpHeaders`.
  static const String cacheControlHeader;

  /// Whether the connection uses chunked transfer encoding.
  ///
  /// Reflects and modifies the value of the transferEncodingHeader header.
  bool chunkedTransferEncoding;

  /// Removes all headers.
  ///
  /// Some headers have system supplied values which cannot be removed. All other header values are removed, and header names with not remaining values are no longer considered present.
  void clear();

  /// Declared by `dart:io`. Use `static const String connectionHeader;` on `HttpHeaders`.
  static const String connectionHeader;

  /// Declared by `dart:io`. Use `static const String contentDisposition;` on `HttpHeaders`.
  static const String contentDisposition;

  /// Declared by `dart:io`. Use `static const String contentEncodingHeader;` on `HttpHeaders`.
  static const String contentEncodingHeader;

  /// Declared by `dart:io`. Use `static const String contentLanguageHeader;` on `HttpHeaders`.
  static const String contentLanguageHeader;

  /// The value of the contentLengthHeader header, if any.
  ///
  /// The value is negative if there is no content length set.
  int contentLength;

  /// Declared by `dart:io`. Use `static const String contentLengthHeader;` on `HttpHeaders`.
  static const String contentLengthHeader;

  /// Declared by `dart:io`. Use `static const String contentLocationHeader;` on `HttpHeaders`.
  static const String contentLocationHeader;

  /// Declared by `dart:io`. Use `static const String contentMD5Header;` on `HttpHeaders`.
  static const String contentMD5Header;

  /// Declared by `dart:io`. Use `static const String contentRangeHeader;` on `HttpHeaders`.
  static const String contentRangeHeader;

  /// The ContentType of the contentTypeHeader header, if any.
  ContentType? contentType;

  /// Declared by `dart:io`. Use `static const String contentTypeHeader;` on `HttpHeaders`.
  static const String contentTypeHeader;

  /// Declared by `dart:io`. Use `static const String cookieHeader;` on `HttpHeaders`.
  static const String cookieHeader;

  /// The date specified by the dateHeader header, if any.
  DateTime? date;

  /// Declared by `dart:io`. Use `static const String dateHeader;` on `HttpHeaders`.
  static const String dateHeader;

  /// Declared by `dart:io`. Use `static const List<String> entityHeaders;` on `HttpHeaders`.
  static const List<String> entityHeaders;

  /// Declared by `dart:io`. Use `static const String etagHeader;` on `HttpHeaders`.
  static const String etagHeader;

  /// Declared by `dart:io`. Use `static const String expectHeader;` on `HttpHeaders`.
  static const String expectHeader;

  /// The date and time specified by the expiresHeader header, if any.
  DateTime? expires;

  /// Declared by `dart:io`. Use `static const String expiresHeader;` on `HttpHeaders`.
  static const String expiresHeader;

  /// Performs the `action` on each header.
  ///
  /// The `action` function is called with each header's name and a list of the header's values. The casing of the name string is determined by the last add or set operation for that particular header, which defaults to lower-casing the header name unless explicitly set to preserve the case.
  void forEach(void action( String name, List<String> values ));

  /// Declared by `dart:io`. Use `static const String fromHeader;` on `HttpHeaders`.
  static const String fromHeader;

  /// Declared by `dart:io`. Use `static const List<String> generalHeaders;` on `HttpHeaders`.
  static const List<String> generalHeaders;

  /// The value of the hostHeader header, if any.
  String? host;

  /// Declared by `dart:io`. Use `static const String hostHeader;` on `HttpHeaders`.
  static const String hostHeader;

  /// Declared by `dart:io`. Use `static const String ifMatchHeader;` on `HttpHeaders`.
  static const String ifMatchHeader;

  /// The date and time specified by the ifModifiedSinceHeader header, if any.
  DateTime? ifModifiedSince;

  /// Declared by `dart:io`. Use `static const String ifModifiedSinceHeader;` on `HttpHeaders`.
  static const String ifModifiedSinceHeader;

  /// Declared by `dart:io`. Use `static const String ifNoneMatchHeader;` on `HttpHeaders`.
  static const String ifNoneMatchHeader;

  /// Declared by `dart:io`. Use `static const String ifRangeHeader;` on `HttpHeaders`.
  static const String ifRangeHeader;

  /// Declared by `dart:io`. Use `static const String ifUnmodifiedSinceHeader;` on `HttpHeaders`.
  static const String ifUnmodifiedSinceHeader;

  /// Declared by `dart:io`. Use `static const String lastModifiedHeader;` on `HttpHeaders`.
  static const String lastModifiedHeader;

  /// Declared by `dart:io`. Use `static const String locationHeader;` on `HttpHeaders`.
  static const String locationHeader;

  /// Declared by `dart:io`. Use `static const String maxForwardsHeader;` on `HttpHeaders`.
  static const String maxForwardsHeader;

  /// Disables folding for the header named `name` when sending the HTTP header.
  ///
  /// By default, multiple header values are folded into a single header line by separating the values with commas.
  void noFolding(String name);

  /// The values for the header named `name`.
  ///
  /// Returns null if there is no header with the provided name, otherwise returns a new list containing the current values. Not that modifying the list does not change the header.
  List<String>? operator [](String name);

  /// Whether the connection is persistent (keep-alive).
  bool persistentConnection;

  /// The value of the port part of the hostHeader header, if any.
  int? port;

  /// Declared by `dart:io`. Use `static const String pragmaHeader;` on `HttpHeaders`.
  static const String pragmaHeader;

  /// Declared by `dart:io`. Use `static const String proxyAuthenticateHeader;` on `HttpHeaders`.
  static const String proxyAuthenticateHeader;

  /// Declared by `dart:io`. Use `static const String proxyAuthorizationHeader;` on `HttpHeaders`.
  static const String proxyAuthorizationHeader;

  /// Declared by `dart:io`. Use `static const String rangeHeader;` on `HttpHeaders`.
  static const String rangeHeader;

  /// Declared by `dart:io`. Use `static const String refererHeader;` on `HttpHeaders`.
  static const String refererHeader;

  /// Removes a specific value for a header name.
  ///
  /// Some headers have system supplied values which cannot be removed. For all other headers and values, the `value` is converted to a string in the same way as for add, then that string value is removed from the current values of `name`. If there are no remaining values for `name`, the header is no longer considered present.
  void remove(String name, Object value);

  /// Removes all values for the specified header name.
  ///
  /// Some headers have system supplied values which cannot be removed. All other values for `name` are removed. If there are no remaining values for `name`, the header is no longer considered present.
  void removeAll(String name);

  /// Declared by `dart:io`. Use `static const List<String> requestHeaders;` on `HttpHeaders`.
  static const List<String> requestHeaders;

  /// Declared by `dart:io`. Use `static const List<String> responseHeaders;` on `HttpHeaders`.
  static const List<String> responseHeaders;

  /// Declared by `dart:io`. Use `static const String retryAfterHeader;` on `HttpHeaders`.
  static const String retryAfterHeader;

  /// Declared by `dart:io`. Use `static const String serverHeader;` on `HttpHeaders`.
  static const String serverHeader;

  /// Sets the header `name` to `value`.
  ///
  /// Removes all existing values for the header named `name` and then adds `value` to it.
  void set(String name, Object value, { bool preserveHeaderCase = false, });

  /// Declared by `dart:io`. Use `static const String setCookieHeader;` on `HttpHeaders`.
  static const String setCookieHeader;

  /// Declared by `dart:io`. Use `static const String teHeader;` on `HttpHeaders`.
  static const String teHeader;

  /// Declared by `dart:io`. Use `static const String trailerHeader;` on `HttpHeaders`.
  static const String trailerHeader;

  /// Declared by `dart:io`. Use `static const String transferEncodingHeader;` on `HttpHeaders`.
  static const String transferEncodingHeader;

  /// Declared by `dart:io`. Use `static const String upgradeHeader;` on `HttpHeaders`.
  static const String upgradeHeader;

  /// Declared by `dart:io`. Use `static const String userAgentHeader;` on `HttpHeaders`.
  static const String userAgentHeader;

  /// Convenience method for the value for a single valued header.
  ///
  /// The value must not have more than one value.
  String? value(String name);

  /// Declared by `dart:io`. Use `static const String varyHeader;` on `HttpHeaders`.
  static const String varyHeader;

  /// Declared by `dart:io`. Use `static const String viaHeader;` on `HttpHeaders`.
  static const String viaHeader;

  /// Declared by `dart:io`. Use `static const String warningHeader;` on `HttpHeaders`.
  static const String warningHeader;

  /// Declared by `dart:io`. Use `static const String wwwAuthenticateHeader;` on `HttpHeaders`.
  static const String wwwAuthenticateHeader;

}
