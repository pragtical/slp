import 'dart:convert';

/// A ChunkedConversionSink is used to transmit data more efficiently between two converters during chunked conversions.
///
/// The basic `ChunkedConversionSink` is just a Sink, and converters should work with a plain `Sink`, but may work more efficiently with certain specialized types of `ChunkedConversionSink`.
class ChunkedConversionSink implements Sink {

  /// Declared by `dart:convert`. Use `ChunkedConversionSink.withCallback(void callback( List<T> accumulated ));` on `ChunkedConversionSink`.
  ChunkedConversionSink.withCallback(void callback( List<T> accumulated ));

  /// Adds chunked data to this sink.
  ///
  /// This method is also used when converters are used as StreamTransformers.
  void add(T chunk);

  /// Closes the sink.
  ///
  /// This signals the end of the chunked conversion. This method is called when converters are used as StreamTransformer's.
  void close();

}
