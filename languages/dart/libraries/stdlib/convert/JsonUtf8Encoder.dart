import 'dart:convert';

/// Encoder that encodes a single object as a UTF-8 encoded JSON string.
///
/// This encoder works equivalently to first converting the object to a JSON string, and then UTF-8 encoding the string, but without creating an intermediate string.
class JsonUtf8Encoder extends int {

  /// Create converter.
  ///
  /// If `indent` is non-`null`, the converter attempts to "pretty-print" the JSON, and uses `indent` as the indentation. Otherwise the result has no whitespace outside of string literals. If `indent` contains characters that are not valid JSON whitespace characters, the result will not be valid JSON. JSON whitespace characters are space (U+0020), tab (U+0009), line feed (U+000a) and carriage return (U+000d) (ECMA 404).
  JsonUtf8Encoder([ String? indent, dynamic toEncodable( dynamic object )?, int? bufferSize ]);

  /// Transforms the provided `stream`.
  ///
  /// Returns a new stream with events that are computed from events of the provided `stream`.
  Stream<List<int>> bind(Stream<Object?> stream);

  /// Convert `object` into UTF-8 encoded JSON.
  List<int> convert(Object? object);

  /// Start a chunked conversion.
  ///
  /// Only one object can be passed into the returned sink.
  ChunkedConversionSink<Object?> startChunkedConversion(Sink<List<int>> sink);

}
