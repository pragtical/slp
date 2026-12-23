import 'dart:convert';

/// A Converter converts data from one representation into another.
///
/// The Converter class provides a default implementation for every method other than convert.
class Converter implements StreamTransformerBase {

  /// Declared by `dart:convert`. Use `Converter();` on `Converter`.
  Converter();

  /// Transforms the provided `stream`.
  ///
  /// Returns a new stream with events that are computed from events of the provided `stream`.
  Stream<T> bind(Stream<S> stream);

  /// Provides a `Converter<RS, RT>` view of this stream transformer.
  ///
  /// The resulting transformer will check at run-time that all conversion inputs are actually instances of `S`, and it will check that all conversion output produced by this converter are actually instances of `RT`.
  Converter<RS, RT> cast<RS, RT>();

  /// Adapts `source` to be a `Converter<TS, TT>`.
  ///
  /// This allows `source` to be used at the new type, but at run-time it must satisfy the requirements of both the new type and its original type.
  static Converter<TS, TT> castFrom<SS, ST, TS, TT>(Converter<SS, ST> source);

  /// Converts `input` and returns the result of the conversion.
  T convert(S input);

  /// Fuses `this` with `other`.
  ///
  /// Encoding with the resulting converter is equivalent to converting with `this` before converting with `other`.
  Converter<S, TT> fuse<TT>(Converter<T, TT> other);

  /// Starts a chunked conversion.
  ///
  /// The returned sink serves as input for the long-running conversion. The given `sink` serves as output.
  Sink<S> startChunkedConversion(Sink<T> sink);

}
