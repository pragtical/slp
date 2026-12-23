import 'dart:convert';

/// This class converts JSON objects to strings.
///
/// Example:
class JsonEncoder extends String {

  /// Creates a JSON encoder.
  ///
  /// The JSON encoder handles numbers, strings, booleans, null, lists and maps with string keys directly.
  JsonEncoder([ Object? toEncodable( dynamic )? ]);

  /// Creates a JSON encoder that creates multi-line JSON.
  ///
  /// The encoding of elements of lists and maps are indented and put on separate lines. The `indent` string is prepended to these elements, once for each level of indentation.
  JsonEncoder.withIndent(String? indent, [ Object? toEncodable( dynamic )? ]);

  /// Transforms the provided `stream`.
  ///
  /// Returns a new stream with events that are computed from events of the provided `stream`.
  Stream<String> bind(Stream<Object?> stream);

  /// Converts `object` to a JSON String.
  ///
  /// Directly serializable values are num, String, bool, and Null, as well as some List and Map values. For List, the elements must all be serializable. For Map, the keys must be String and the values must be serializable.
  String convert(Object? object);

  /// Fuses `this` with `other`.
  ///
  /// Encoding with the resulting converter is equivalent to converting with `this` before converting with `other`.
  Converter<Object?, T> fuse<T>(Converter<String, T> other);

  /// The string used for indention.
  ///
  /// When generating multi-line output, this string is inserted once at the beginning of each indented line for each level of indentation.
  String? indent;

  /// Starts a chunked conversion.
  ///
  /// The converter works more efficiently if the given `sink` is a StringConversionSink.
  ChunkedConversionSink<Object?> startChunkedConversion(Sink<String> sink);

}
