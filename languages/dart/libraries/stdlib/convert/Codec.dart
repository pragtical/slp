import 'dart:convert';

/// A Codec encodes and (if supported) decodes data.
///
/// Codecs can be fused. For example fusing json and utf8 produces an encoder that can convert Json objects directly to bytes, or can decode bytes directly to json objects.
class Codec {

  /// Declared by `dart:convert`. Use `Codec();` on `Codec`.
  Codec();

  /// Decodes `encoded` data.
  ///
  /// The input is decoded as if by `decoder.convert`.
  S decode(T encoded);

  /// Returns the decoder of `this`, converting from `T` to `S`.
  ///
  /// It may be stateful and should not be reused.
  Converter<T, S> decoder;

  /// Encodes `input`.
  ///
  /// The input is encoded as if by `encoder.convert`.
  T encode(S input);

  /// Returns the encoder from `S` to `T`.
  ///
  /// It may be stateful and should not be reused.
  Converter<S, T> encoder;

  /// Fuses `this` with `other`.
  ///
  /// When encoding, the resulting codec encodes with `this` before encoding with `other`.
  Codec<S, R> fuse<R>(Codec<T, R> other);

  /// Inverts `this`.
  ///
  /// The encoder and decoder of the resulting codec are swapped.
  Codec<T, S> inverted;

}
