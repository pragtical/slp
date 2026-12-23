import 'dart:convert';

/// This class converts strings of only ISO Latin-1 characters to bytes.
///
/// Example:
class Latin1Encoder extends int {

  /// Declared by `dart:convert`. Use `Latin1Encoder();` on `Latin1Encoder`.
  Latin1Encoder();

  /// Transforms the provided `stream`.
  ///
  /// Returns a new stream with events that are computed from events of the provided `stream`.
  Stream<List<int>> bind(Stream<String> stream);

  /// Converts the String into a list of its code units.
  ///
  /// If `start` and `end` are provided, only the substring `string.substring(start, end)` is used as input to the conversion.
  Uint8List convert(String string, [ int start = 0, int? end ]);

  /// Starts a chunked conversion.
  ///
  /// The converter works more efficiently if the given `sink` is a ByteConversionSink.
  StringConversionSink startChunkedConversion(Sink<List<int>> sink);

}
