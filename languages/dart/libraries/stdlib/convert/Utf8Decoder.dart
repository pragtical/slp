import 'dart:convert';

/// This class converts UTF-8 code units (lists of unsigned 8-bit integers) to a string.
///
/// Example:
class Utf8Decoder extends String {

  /// Instantiates a new Utf8Decoder.
  ///
  /// The optional `allowMalformed` argument defines how convert deals with invalid or unterminated character sequences.
  Utf8Decoder({ bool allowMalformed = false, });

  /// Transforms the provided `stream`.
  ///
  /// Returns a new stream with events that are computed from events of the provided `stream`.
  Stream<String> bind(Stream<List<int>> stream);

  /// Converts the UTF-8 `codeUnits` (a list of unsigned 8-bit integers) to the corresponding string.
  ///
  /// Uses the code units from `start` to, but not including, `end`. If `end` is omitted, it defaults to `codeUnits.length`.
  String convert(List<int> codeUnits, [ int start = 0, int? end ]);

  /// Fuses `this` with `other`.
  ///
  /// Encoding with the resulting converter is equivalent to converting with `this` before converting with `other`.
  Converter<List<int>, TT> fuse<T>(Converter<String, T> next);

  /// Starts a chunked conversion.
  ///
  /// The converter works more efficiently if the given `sink` is a StringConversionSink.
  ByteConversionSink startChunkedConversion(Sink<String> sink);

}
