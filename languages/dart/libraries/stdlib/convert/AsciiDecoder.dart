import 'dart:convert';

/// Converts ASCII bytes to string.
///
/// Example:
class AsciiDecoder extends String {

  /// Declared by `dart:convert`. Use `AsciiDecoder({ bool allowInvalid = false, });` on `AsciiDecoder`.
  AsciiDecoder({ bool allowInvalid = false, });

  /// Transforms the provided `stream`.
  ///
  /// Returns a new stream with events that are computed from events of the provided `stream`.
  Stream<String> bind(Stream<List<int>> stream);

  /// Converts the `bytes` (a list of unsigned 7- or 8-bit integers) to the corresponding string.
  ///
  /// If `start` and `end` are provided, only the sub-list of bytes from `start` to `end` (`end` not inclusive) is used as input to the conversion.
  String convert(List<int> bytes, [ int start = 0, int? end ]);

  /// Starts a chunked conversion.
  ///
  /// The converter works more efficiently if the given `sink` is a StringConversionSink.
  ByteConversionSink startChunkedConversion(Sink<String> sink);

}
