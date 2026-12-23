import 'dart:convert';

/// Open-ended set of encodings.
///
/// An encoding is a Codec encoding strings to lists of byte.
class Encoding extends int {

  /// Declared by `dart:convert`. Use `Encoding();` on `Encoding`.
  Encoding();

  /// Declared by `dart:convert`. Use `Future<String> decodeStream(Stream<List<int>> byteStream);` on `Encoding`.
  Future<String> decodeStream(Stream<List<int>> byteStream);

  /// Returns the decoder of `this`, converting from `List<int>` to `String`.
  ///
  /// It may be stateful and should not be reused.
  Converter<List<int>, String> decoder;

  /// Returns the encoder from `String` to `List<int>`.
  ///
  /// It may be stateful and should not be reused.
  Converter<String, List<int>> encoder;

  /// Returns an Encoding for a named character set.
  ///
  /// The names used are the IANA official names for the character set (see IANA character sets). The names are case insensitive.
  static Encoding? getByName(String? name);

  /// Name of the encoding.
  ///
  /// If the encoding is standardized, this is the lower-case version of one of the IANA official names for the character set (see http://www.iana.org/assignments/character-sets/character-sets.xml)
  String name;

}
