import 'dart:io';

/// The system encoding is the current code page on Windows and UTF-8 on Linux and Mac.
class SystemEncoding extends Encoding {

  /// Creates a const SystemEncoding.
  ///
  /// Users should use the top-level constant, systemEncoding.
  SystemEncoding();

  /// Decodes `encoded` data.
  ///
  /// The input is decoded as if by `decoder.convert`.
  String decode(List<int> encoded);

  /// Returns the decoder of `this`, converting from `List<int>` to `String`.
  ///
  /// It may be stateful and should not be reused.
  Converter<List<int>, String> decoder;

  /// Encodes `input`.
  ///
  /// The input is encoded as if by `encoder.convert`.
  List<int> encode(String input);

  /// Returns the encoder from `String` to `List<int>`.
  ///
  /// It may be stateful and should not be reused.
  Converter<String, List<int>> encoder;

  /// Name of the encoding.
  ///
  /// If the encoding is standardized, this is the lower-case version of one of the IANA official names for the character set (see http://www.iana.org/assignments/character-sets/character-sets.xml)
  String name;

}
