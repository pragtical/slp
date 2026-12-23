import 'dart:convert';

/// A sink for converters to efficiently transmit String data.
///
/// Instead of limiting the interface to one non-chunked String it accepts partial strings or can be transformed into a byte sink that accepts UTF-8 code units.
class StringConversionSink implements ChunkedConversionSink {

  /// Declared by `dart:convert`. Use `StringConversionSink.from(Sink<String> sink);` on `StringConversionSink`.
  StringConversionSink.from(Sink<String> sink);

  /// Creates a new instance wrapping the given `sink`.
  ///
  /// Every string that is added to the returned instance is forwarded to the `sink`. The instance is allowed to buffer and is not required to forward immediately.
  StringConversionSink.fromStringSink(StringSink sink);

  /// Declared by `dart:convert`. Use `StringConversionSink();` on `StringConversionSink`.
  StringConversionSink();

  /// Declared by `dart:convert`. Use `StringConversionSink.withCallback(void callback( String accumulated ));` on `StringConversionSink`.
  StringConversionSink.withCallback(void callback( String accumulated ));

  /// Adds chunked data to this sink.
  ///
  /// This method is also used when converters are used as StreamTransformers.
  void add(String str);

  /// Adds the next `chunk` to `this`.
  ///
  /// Adds the substring defined by `start` and `end`-exclusive to `this`.
  void addSlice(String chunk, int start, int end, bool isLast,);

  /// Returns `this` as a ClosableStringSink.
  ///
  /// If used, this method must be the first and only call to `this`. It invalidates `this`. All further operations must be performed on the result.
  ClosableStringSink asStringSink();

  /// Returns `this` as a sink that accepts UTF-8 input.
  ///
  /// If used, this method must be the first and only call to `this`. It invalidates `this`. All further operations must be performed on the result.
  ByteConversionSink asUtf8Sink(bool allowMalformed);

}
