/// A parsed URI, such as a URL.
///
/// To create a URI with specific components, use Uri.new:
class Uri {

  /// Creates a `data:` URI containing an encoding of `bytes`.
  ///
  /// Defaults to Base64 encoding the bytes, but if `percentEncoded` is `true`, the bytes will instead be percent encoded (any non-ASCII or non-valid-ASCII-character byte is replaced by a percent encoding).
  Uri.dataFromBytes(List<int> bytes, { String mimeType = "application&#47;octet-stream", Map<String, String>? parameters, bool percentEncoded = false, });

  /// Creates a `data:` URI containing the `content` string.
  ///
  /// Converts the content to bytes using `encoding` or the charset specified in `parameters` (defaulting to US-ASCII if not specified or unrecognized), then encodes the bytes into the resulting data URI.
  Uri.dataFromString(String content, { String? mimeType, Encoding? encoding, Map<String, String>? parameters, bool base64 = false, });

  /// Like Uri.file except that a non-empty URI path ends in a slash.
  ///
  /// If `path` is not empty, and it doesn't end in a directory separator, then a slash is added to the returned URI's path. In all other cases, the result is the same as returned by `Uri.file`.
  Uri.directory(String path, { bool? windows, });

  /// Creates a new file URI from an absolute or relative file path.
  ///
  /// The file path is passed in `path`.
  Uri.file(String path, { bool? windows, });

  /// Creates a new `http` URI from authority, path and query.
  ///
  /// Example:
  Uri.http(String authority, [ String unencodedPath, Map<String, dynamic>? queryParameters ]);

  /// Creates a new `https` URI from authority, path and query.
  ///
  /// This constructor is the same as Uri.http except for the scheme which is set to `https`.
  Uri.https(String authority, [ String unencodedPath, Map<String, dynamic>? queryParameters ]);

  /// Creates a new URI from its components.
  ///
  /// Each component is set through a named argument. Any number of components can be provided. The `path` and `query` components can be set using either of two different named arguments.
  Uri({ String? scheme, String? userInfo, String? host, int? port, String? path, Iterable<String>? pathSegments, String? query, Map<String, dynamic>? queryParameters, String? fragment, });

  /// The authority component.
  ///
  /// The authority is formatted from the userInfo, host and port parts.
  String authority;

  /// The natural base URI for the current platform.
  ///
  /// When running in a browser, this is the current URL of the current page (from `window.location.href`).
  Uri base;

  /// Access the structure of a `data:` URI.
  ///
  /// Returns a UriData object for `data:` URIs and `null` for all other URIs. The UriData object can be used to access the media type and data of a `data:` URI.
  UriData? data;

  /// Decodes the percent-encoding in `encodedComponent`.
  ///
  /// Note that decoding a URI component might change its meaning as some of the decoded characters could be characters which are delimiters for a given URI component type. Always split a URI component using the delimiters for the component before decoding the individual parts.
  static String decodeComponent(String encodedComponent);

  /// Decodes the percent-encoding in `uri`.
  ///
  /// Note that decoding a full URI might change its meaning as some of the decoded characters could be reserved characters. In most cases, an encoded URI should be parsed into components using Uri.parse before decoding the separate components.
  static String decodeFull(String uri);

  /// Decodes the percent-encoding in `encodedComponent`, converting pluses to spaces.
  ///
  /// It will create a byte-list of the decoded characters, and then use `encoding` to decode the byte-list to a String. The default encoding is UTF-8.
  static String decodeQueryComponent(String encodedComponent, { Encoding encoding = utf8, });

  /// Encode the string `component` using percent-encoding to make it safe for literal use as a URI component.
  ///
  /// All characters except uppercase and lowercase letters, digits and the characters `-_.!~*'()` are percent-encoded. This is the set of characters specified in RFC 2396 and which is specified for the encodeUriComponent in ECMA-262 version 5.1.
  static String encodeComponent(String component);

  /// Encodes the string `uri` using percent-encoding to make it safe for literal use as a full URI.
  ///
  /// All characters except uppercase and lowercase letters, digits and the characters `!#$&'()*+,-./:;=?@_~` are percent-encoded. This is the set of characters specified in ECMA-262 version 5.1 for the encodeURI function.
  static String encodeFull(String uri);

  /// Encodes the string `component` according to the HTML 4.01 rules for encoding the posting of a HTML form as a query string component.
  ///
  /// The component is first encoded to bytes using `encoding`. The default is to use utf8 encoding, which preserves all the characters that don't need encoding.
  static String encodeQueryComponent(String component, { Encoding encoding = utf8, });

  /// The fragment identifier component.
  ///
  /// The value is the empty string if there is no fragment identifier component.
  String fragment;

  /// Whether the URI has an absolute path (starting with '/').
  bool hasAbsolutePath;

  /// Whether the URI has an authority component.
  bool hasAuthority;

  /// Whether the URI has an empty path.
  bool hasEmptyPath;

  /// Whether the URI has a fragment part.
  bool hasFragment;

  /// Whether the URI has an explicit port.
  ///
  /// If the port number is the default port number (zero for unrecognized schemes, with http (80) and https (443) being recognized), then the port is made implicit and omitted from the URI.
  bool hasPort;

  /// Whether the URI has a query part.
  bool hasQuery;

  /// Whether the URI has a scheme component.
  bool hasScheme;

  /// Returns a hash code computed as `toString().hashCode`.
  ///
  /// This guarantees that URIs with the same normalized string representation have the same hash code.
  int hashCode;

  /// The host part of the authority component.
  ///
  /// The value is the empty string if there is no authority component and hence no host.
  String host;

  /// Whether the URI is absolute.
  ///
  /// A URI is an absolute URI in the sense of RFC 3986 if it has a scheme and no fragment.
  bool isAbsolute;

  /// Whether the scheme of this Uri is `scheme`.
  ///
  /// The `scheme` should be the same as the one returned by Uri.scheme, but doesn't have to be case-normalized to lower-case characters.
  bool isScheme(String scheme);

  /// Returns a URI where the path has been normalized.
  ///
  /// A normalized path does not contain `.` segments or non-leading `..` segments. Only a relative path with no scheme or authority may contain leading `..` segments; a path that starts with `/` will also drop any leading `..` segments.
  Uri normalizePath();

  /// A URI is equal to another URI with the same normalized representation.
  bool operator ==(Object other);

  /// Returns the origin of the URI in the form scheme://host:port for the schemes http and https.
  ///
  /// It is an error if the scheme is not "http" or "https", or if the host name is missing or empty.
  String origin;

  /// Creates a new `Uri` object by parsing a URI string.
  ///
  /// If `start` and `end` are provided, they must specify a valid substring of `uri`, and only the substring from `start` to `end` is parsed as a URI.
  static Uri parse(String uri, [ int start = 0, int? end ]);

  /// Parses the `host` as an IP version 4 (IPv4) address, returning the address as a list of 4 bytes in network byte order (big endian).
  ///
  /// If `start` and `end` are provided, only that range, which must be a valid range of `host`, is parsed. Defaults to all of `host`.
  static List<int> parseIPv4Address(String host, [ @Since.new('3.10') int start = 0, @Since.new('3.10') int? end ]);

  /// Parses the `host` as an IP version 6 (IPv6) address.
  ///
  /// Returns the address as a list of 16 bytes in network byte order (big endian).
  static List<int> parseIPv6Address(String host, [ int start = 0, int? end ]);

  /// The path component.
  ///
  /// The path is the actual substring of the URI representing the path, and it is encoded where necessary. To get direct access to the decoded path, use pathSegments.
  String path;

  /// The URI path split into its segments.
  ///
  /// Each of the segments in the list has been decoded. If the path is empty, the empty list will be returned. A leading slash `/` does not affect the segments returned.
  List<String> pathSegments;

  /// The port part of the authority component.
  ///
  /// The value is the default port if there is no port number in the authority component. That's 80 for http, 443 for https, and 0 for everything else.
  int port;

  /// The query component.
  ///
  /// The value is the actual substring of the URI representing the query part, and it is encoded where necessary. To get direct access to the decoded query, use queryParameters.
  String query;

  /// The URI query split into a map according to the rules specified for FORM post in the HTML 4.01 specification section 17.13.4.
  ///
  /// Each key and value in the resulting map has been decoded. If there is no query, the empty map is returned.
  Map<String, String> queryParameters;

  /// Returns the URI query split into a map according to the rules specified for FORM post in the HTML 4.01 specification section 17.13.4.
  ///
  /// Each key and value in the resulting map has been decoded. If there is no query, the map is empty.
  Map<String, List<String>> queryParametersAll;

  /// Creates a `Uri` that differs from this only in not having a fragment.
  ///
  /// If this `Uri` does not have a fragment, it is itself returned.
  Uri removeFragment();

  /// Creates a new `Uri` based on this one, but with some parts replaced.
  ///
  /// This method takes the same parameters as the Uri constructor, and they have the same meaning.
  Uri replace({ String? scheme, String? userInfo, String? host, int? port, String? path, Iterable<String>? pathSegments, String? query, Map<String, dynamic>? queryParameters, String? fragment, });

  /// Resolve `reference` as an URI relative to `this`.
  ///
  /// First turn `reference` into a URI using Uri.parse. Then resolve the resulting URI relative to `this`.
  Uri resolve(String reference);

  /// Resolve `reference` as a URI relative to `this`.
  ///
  /// Returns the resolved URI.
  Uri resolveUri(Uri reference);

  /// The scheme component of the URI.
  ///
  /// The value is the empty string if there is no scheme component.
  String scheme;

  /// Splits the `query` into a map according to the rules specified for FORM post in the HTML 4.01 specification section 17.13.4.
  ///
  /// Each key and value in the returned map has been decoded. If the `query` is the empty string, an empty map is returned.
  static Map<String, String> splitQueryString(String query, { Encoding encoding = utf8, });

  /// Creates a file path from a file URI.
  ///
  /// The returned path has either Windows or non-Windows semantics.
  String toFilePath({ bool? windows, });

  /// The normalized string representation of the URI.
  String toString();

  /// Creates a new `Uri` object by parsing a URI string.
  ///
  /// If `start` and `end` are provided, they must specify a valid substring of `uri`, and only the substring from `start` to `end` is parsed as a URI.
  static Uri? tryParse(String uri, [ int start = 0, int? end ]);

  /// The user info part of the authority component.
  ///
  /// The value is the empty string if there is no user info in the authority component.
  String userInfo;

}
