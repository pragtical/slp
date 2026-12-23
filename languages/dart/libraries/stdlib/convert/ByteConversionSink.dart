import 'dart:convert';

/// The ByteConversionSink provides an interface for converters to efficiently transmit byte data.
///
/// Instead of limiting the interface to one non-chunked list of bytes it accepts its input in chunks (themselves being lists of bytes).
class ByteConversionSink implements ChunkedConversionSink {

  /// Declared by `dart:convert`. Use `ByteConversionSink.from(Sink<List<int>> sink);` on `ByteConversionSink`.
  ByteConversionSink.from(Sink<List<int>> sink);

  /// Declared by `dart:convert`. Use `ByteConversionSink();` on `ByteConversionSink`.
  ByteConversionSink();

  /// Declared by `dart:convert`. Use `ByteConversionSink.withCallback(void callback( List<int> accumulated ));` on `ByteConversionSink`.
  ByteConversionSink.withCallback(void callback( List<int> accumulated ));

  /// Adds the next `chunk` to `this`.
  ///
  /// Adds the bytes defined by `start` and `end`-exclusive to `this`.
  void addSlice(List<int> chunk, int start, int end, bool isLast,);

}
