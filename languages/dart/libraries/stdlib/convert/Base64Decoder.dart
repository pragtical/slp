import 'dart:convert';

/// Decoder for base64 encoded data.
///
/// This decoder accepts both base64 and base64url ("url-safe") encodings.
class Base64Decoder extends int {

  /// Declared by `dart:convert`. Use `Base64Decoder();` on `Base64Decoder`.
  Base64Decoder();

  /// Decodes the characters of `input` from `start` to `end` as base64.
  ///
  /// If `start` is omitted, it defaults to the start of `input`. If `end` is omitted, it defaults to the end of `input`.
  Uint8List convert(String input, [ int start = 0, int? end ]);

  /// Starts a chunked conversion.
  ///
  /// The returned sink serves as input for the long-running conversion. The given `sink` serves as output.
  StringConversionSink startChunkedConversion(Sink<List<int>> sink);

}
