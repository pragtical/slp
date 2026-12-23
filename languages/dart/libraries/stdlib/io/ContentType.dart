import 'dart:io';

/// A MIME/IANA media type used as the value of the HttpHeaders.contentTypeHeader header.
///
/// A ContentType is immutable.
class ContentType implements HeaderValue {

  /// Creates a new content type object setting the primary type and sub type. The charset and additional parameters can also be set using `charset` and `parameters`. If charset is passed and `parameters` contains charset as well the passed `charset` will override the value in parameters. Keys passed in parameters will be converted to lower case. The `charset` entry, whether passed as `charset` or in `parameters`, will have its value converted to lower-case.
  ContentType(String primaryType, String subType, { String? charset, Map<String, String?> parameters = const {}, });

  /// Content type for binary data.
  ///
  /// application/octet-stream
  ContentType binary;

  /// Gets the character set, if any.
  ///
  /// For the full content type `text/html;charset=utf-8`, the charset value is the string `utf-8`.
  String? charset;

  /// Content type for HTML using UTF-8 encoding.
  ///
  /// text/html; charset=utf-8
  ContentType html;

  /// Content type for JSON using UTF-8 encoding.
  ///
  /// application/json; charset=utf-8
  ContentType json;

  /// Gets the MIME type and subtype, without any parameters.
  ///
  /// For the full content type `text/html;charset=utf-8`, the mimeType value is the string `text/html`.
  String mimeType;

  /// Creates a new content type object from parsing a Content-Type header value. As primary type, sub type and parameter names and values are not case sensitive all these values will be converted to lower case. Parsing this string
  ///
  /// will create a content type object with primary type "text", subtype "html" and parameter "charset" with value "utf-8". There may be more parameters supplied, but they are not recognized by this class.
  static ContentType parse(String value);

  /// Gets the primary type.
  ///
  /// For the full content type `text/html;charset=utf-8`, the primaryType value is the string `text`.
  String primaryType;

  /// Gets the subtype.
  ///
  /// For the full content type `text/html;charset=utf-8`, the subType value is the string `html`. May be the empty string.
  String subType;

  /// Content type for plain text using UTF-8 encoding.
  ContentType text;

}
