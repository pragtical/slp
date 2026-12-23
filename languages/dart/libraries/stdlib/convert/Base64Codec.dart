import 'dart:convert';

/// A base64 encoder and decoder.
///
/// A Base64Codec allows base64 encoding bytes into ASCII strings and decoding valid encodings back to bytes.
class Base64Codec extends String {

  /// Declared by `dart:convert`. Use `Base64Codec();` on `Base64Codec`.
  Base64Codec();

  /// Declared by `dart:convert`. Use `Base64Codec.urlSafe();` on `Base64Codec`.
  Base64Codec.urlSafe();

  /// Decodes `encoded`.
  ///
  /// The input is decoded as if by `decoder.convert`.
  Uint8List decode(String encoded);

  /// Returns the decoder of `this`, converting from `T` to `S`.
  ///
  /// It may be stateful and should not be reused.
  Base64Decoder decoder;

  /// Returns the encoder from `S` to `T`.
  ///
  /// It may be stateful and should not be reused.
  Base64Encoder encoder;

  /// Validates and normalizes the base64 encoded data in `source`.
  ///
  /// Only acts on the substring from `start` to `end`, with `end` defaulting to the end of the string.
  String normalize(String source, [ int start = 0, int? end ]);

}
