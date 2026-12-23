import 'dart:convert';

/// A Latin1Codec encodes strings to ISO Latin-1 (aka ISO-8859-1) bytes and decodes Latin-1 bytes to strings.
class Latin1Codec extends Encoding {

  /// Instantiates a new Latin1Codec.
  ///
  /// If `allowInvalid` is true, the decode method and the converter returned by decoder will default to allowing invalid values. Invalid values are decoded into the Unicode Replacement character (U+FFFD). Calls to the decode method can override this default.
  Latin1Codec({ bool allowInvalid = false, });

  /// Decodes the Latin-1 `bytes` (a list of unsigned 8-bit integers) to the corresponding string.
  ///
  /// If `bytes` contains values that are not in the range 0 .. 255, the decoder will eventually throw a FormatException.
  String decode(List<int> bytes, { bool? allowInvalid, });

  /// Returns the decoder of `this`, converting from `List<int>` to `String`.
  ///
  /// It may be stateful and should not be reused.
  Latin1Decoder decoder;

  /// Encodes `input`.
  ///
  /// The input is encoded as if by `encoder.convert`.
  Uint8List encode(String source);

  /// Returns the encoder from `String` to `List<int>`.
  ///
  /// It may be stateful and should not be reused.
  Latin1Encoder encoder;

  /// The name of this codec, "iso-8859-1".
  String name;

}
