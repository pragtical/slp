import 'dart:convert';

/// Base64 and base64url encoding converter.
///
/// Encodes lists of bytes using base64 or base64url encoding.
class Base64Encoder extends String {

  /// Declared by `dart:convert`. Use `Base64Encoder();` on `Base64Encoder`.
  Base64Encoder();

  /// Declared by `dart:convert`. Use `Base64Encoder.urlSafe();` on `Base64Encoder`.
  Base64Encoder.urlSafe();

  /// Converts `input` and returns the result of the conversion.
  String convert(List<int> input);

  /// Starts a chunked conversion.
  ///
  /// The returned sink serves as input for the long-running conversion. The given `sink` serves as output.
  ByteConversionSink startChunkedConversion(Sink<String> sink);

}
