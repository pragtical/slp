import 'dart:convert';

/// This class converts strings to their UTF-8 code units (a list of unsigned 8-bit integers).
///
/// Example:
class Utf8Encoder extends int {

  /// Declared by `dart:convert`. Use `Utf8Encoder();` on `Utf8Encoder`.
  Utf8Encoder();

  /// Transforms the provided `stream`.
  ///
  /// Returns a new stream with events that are computed from events of the provided `stream`.
  Stream<List<int>> bind(Stream<String> stream);

  /// Converts `string` to its UTF-8 code units (a list of unsigned 8-bit integers).
  ///
  /// If `start` and `end` are provided, only the substring `string.substring(start, end)` is converted.
  Uint8List convert(String string, [ int start = 0, int? end ]);

  /// Starts a chunked conversion.
  ///
  /// The converter works more efficiently if the given `sink` is a ByteConversionSink.
  StringConversionSink startChunkedConversion(Sink<List<int>> sink);

}
