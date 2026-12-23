/// A way to access the structure of a `data:` URI.
///
/// Data URIs are non-hierarchical URIs that can contain any binary data. They are defined by RFC 2397.
class UriData {

  /// Creates a `data:` URI containing an encoding of `bytes`.
  ///
  /// Equivalent to `Uri.dataFromBytes(...).data`, but may be more efficient if the uri itself isn't used.
  UriData.fromBytes(List<int> bytes, { String mimeType = "application&#47;octet-stream", Map<String, String>? parameters, bool percentEncoded = false, });

  /// Creates a `data:` URI containing the `content` string.
  ///
  /// Equivalent to `Uri.dataFromString(...).data`, but may be more efficient if the uri itself isn't used.
  UriData.fromString(String content, { String? mimeType, Encoding? encoding, Map<String, String>? parameters, bool base64 = false, });

  /// Creates a `DataUri` from a Uri which must have `data` as Uri.scheme.
  ///
  /// The `uri` must have scheme `data` and no authority or fragment, and the path (concatenated with the query, if there is one) must be valid as data URI content with the same rules as parse.
  UriData.fromUri(Uri uri);

  /// The charset parameter of the media type.
  ///
  /// If the parameters of the media type contains a `charset` parameter then this returns its value, otherwise it returns `US-ASCII`, which is the default charset for data URIs. If the values contain non-ASCII percent escapes, they are decoded as UTF-8.
  String charset;

  /// The content part of the data URI as bytes.
  ///
  /// If the data is Base64 encoded, it will be decoded to bytes.
  Uint8List contentAsBytes();

  /// Creates a string from the content of the data URI.
  ///
  /// If the content is Base64 encoded, it will be decoded to bytes and then decoded to a string using `encoding`. If encoding is omitted, the value of a `charset` parameter is used if it is recognized by Encoding.getByName; otherwise it defaults to the ascii encoding, which is the default encoding for data URIs that do not specify an encoding.
  String contentAsString({ Encoding? encoding, });

  /// The content part of the data URI, as its actual representation.
  ///
  /// This string may contain percent escapes.
  String contentText;

  /// Whether the data is Base64 encoded or not.
  bool isBase64;

  /// Checks whether the charset parameter of the mime type is `charset`.
  ///
  /// If this URI has no "charset" parameter, it is assumed to have a default of `charset=US-ASCII`. If `charset` is empty, it's treated like `"US-ASCII"`.
  ///
  /// Available since Dart 2.17.
  bool isCharset(String charset);

  /// Whether the charset parameter represents `encoding`.
  ///
  /// If the "charset" parameter is not present in the URI, it defaults to "US-ASCII", which is the ascii encoding. If present, it's converted to an Encoding using Encoding.getByName, and compared to `encoding`.
  ///
  /// Available since Dart 2.17.
  bool isEncoding(Encoding encoding);

  /// Whether the UriData.mimeType is equal to `mimeType`.
  ///
  /// Compares the `data:` URI's MIME type to `mimeType` with a case- insensitive comparison which ignores the case of ASCII letters.
  ///
  /// Available since Dart 2.17.
  bool isMimeType(String mimeType);

  /// The MIME type of the data URI.
  ///
  /// A data URI consists of a "media type" followed by data. The media type starts with a MIME type and can be followed by extra parameters. If the MIME type representation in the URI text contains URI escapes, they are unescaped in the returned string. If the value contain non-ASCII percent escapes, they are decoded as UTF-8.
  String mimeType;

  /// A map representing the parameters of the media type.
  ///
  /// A data URI may contain parameters between the MIME type and the data. This converts these parameters to a map from parameter name to parameter value. The map only contains parameters that actually occur in the URI. The `charset` parameter has a default value even if it doesn't occur in the URI, which is reflected by the charset getter. This means that charset may return a value even if `parameters["charset"]` is `null`.
  Map<String, String> parameters;

  /// Parses a string as a `data` URI.
  ///
  /// The string must have the format:
  static UriData parse(String uri);

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// The Uri that this `UriData` is giving access to.
  ///
  /// Returns a `Uri` with scheme `data` and the remainder of the data URI as path.
  Uri uri;

}
