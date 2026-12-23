import 'dart:io';

/// Representation of a cookie. For cookies received by the server as Cookie header values only name and value properties will be set. When building a cookie for the 'set-cookie' header in the server and when receiving cookies in the client as 'set-cookie' headers all fields can be used.
class Cookie {

  /// Creates a new cookie by parsing a header value from a 'set-cookie' header.
  Cookie.fromSetCookieValue(String value);

  /// Creates a new cookie setting the name and value.
  ///
  /// `name` and `value` must be composed of valid characters according to RFC 6265.
  Cookie(String name, String value);

  /// The domain that the cookie applies to.
  String? domain;

  /// The time at which the cookie expires.
  DateTime? expires;

  /// Whether the cookie is only sent in the HTTP request and is not made available to client side scripts.
  bool httpOnly;

  /// The number of seconds until the cookie expires. A zero or negative value means the cookie has expired.
  int? maxAge;

  /// The name of the cookie.
  ///
  /// Must be a `token` as specified in RFC 6265.
  String name;

  /// The path within the domain that the cookie applies to.
  String? path;

  /// Whether the cookie is available from other sites.
  ///
  /// This value is `null` if the SameSite attribute is not present.
  SameSite? sameSite;

  /// Whether to only send this cookie on secure connections.
  bool secure;

  /// Returns the formatted string representation of the cookie. The string representation can be used for setting the Cookie or 'set-cookie' headers
  String toString();

  /// The value of the cookie.
  ///
  /// Must be a `cookie-value` as specified in RFC 6265.
  String value;

}
