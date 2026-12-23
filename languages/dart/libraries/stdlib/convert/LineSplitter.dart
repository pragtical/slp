import 'dart:convert';

/// A StreamTransformer that splits a String into individual lines.
///
/// A line is terminated by either:
class LineSplitter extends String {

  /// Declared by `dart:convert`. Use `LineSplitter();` on `LineSplitter`.
  LineSplitter();

  /// Transforms the provided `stream`.
  ///
  /// Returns a new stream with events that are computed from events of the provided `stream`.
  Stream<String> bind(Stream<String> stream);

  /// Declared by `dart:convert`. Use `List<String> convert(String data);` on `LineSplitter`.
  List<String> convert(String data);

  /// Split `lines` into individual lines.
  ///
  /// If `start` and `end` are provided, only split the contents of `lines.substring(start, end)`. The `start` and `end` values must specify a valid sub-range of `lines` (`0 <= start <= end <= lines.length`).
  static Iterable<String> split(String lines, [ int start = 0, int? end ]);

  /// Declared by `dart:convert`. Use `StringConversionSink startChunkedConversion(Sink<String> sink);` on `LineSplitter`.
  StringConversionSink startChunkedConversion(Sink<String> sink);

}
