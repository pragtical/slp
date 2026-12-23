import 'dart:convert';

/// A Utf8Codec encodes strings to utf-8 code units (bytes) and decodes UTF-8 code units to strings.
class Utf8Codec extends Encoding {

  /// Instantiates a new Utf8Codec.
  ///
  /// The optional `allowMalformed` argument defines how decoder (and decode) deal with invalid or unterminated character sequences.
  Utf8Codec({ bool allowMalformed = false, });

  /// Decodes the UTF-8 `codeUnits` (a list of unsigned 8-bit integers) to the corresponding string.
  ///
  /// If the `codeUnits` start with the encoding of a unicodeBomCharacterRune, that character is discarded.
  String decode(List<int> codeUnits, { bool? allowMalformed, });

  /// Returns the decoder of `this`, converting from `List<int>` to `String`.
  ///
  /// It may be stateful and should not be reused.
  Utf8Decoder decoder;

  /// Encodes the `string` as UTF-8.
  Uint8List encode(String string);

  /// Returns the encoder from `String` to `List<int>`.
  ///
  /// It may be stateful and should not be reused.
  Utf8Encoder encoder;

  /// The name of this codec is "utf-8".
  String name;

}
