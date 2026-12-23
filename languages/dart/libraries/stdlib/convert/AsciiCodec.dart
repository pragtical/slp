import 'dart:convert';

/// Encoding and decoding of ASCII characters.
///
/// An Encoding (conversion between strings and bytes) that converts ASCII characters (U+0000..U+007F) to and from their corresponding byte values.
class AsciiCodec extends Encoding {

  /// Instantiates a new AsciiCodec.
  ///
  /// If `allowInvalid` is `true`, the decode method and the converter returned by decoder will default to allowing invalid values, which are byte values greater than 127. If allowing invalid values, invalid values will be decoded to the Unicode Replacement character (U+FFFD). If not, a FormatException is be thrown. Calls to the decode method can choose to override this default.
  AsciiCodec({ bool allowInvalid = false, });

  /// Decodes the ASCII `bytes` (a list of unsigned 7-bit integers) to the corresponding string.
  ///
  /// If `bytes` contains values that are not in the range 0 .. 127, the decoder will eventually throw a FormatException.
  String decode(List<int> bytes, { bool? allowInvalid, });

  /// Returns the decoder of `this`, converting from `List<int>` to `String`.
  ///
  /// It may be stateful and should not be reused.
  AsciiDecoder decoder;

  /// Encodes `input`.
  ///
  /// The input is encoded as if by `encoder.convert`.
  Uint8List encode(String source);

  /// Returns the encoder from `String` to `List<int>`.
  ///
  /// It may be stateful and should not be reused.
  AsciiEncoder encoder;

  /// The name of this codec is "us-ascii".
  String name;

}
