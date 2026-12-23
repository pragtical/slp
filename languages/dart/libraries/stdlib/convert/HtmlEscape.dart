import 'dart:convert';

/// Converter which escapes characters with special meaning in HTML.
///
/// The converter finds characters that are significant in the HTML source and replaces them with corresponding HTML entities.
class HtmlEscape extends String {

  /// Create converter that escapes HTML characters.
  ///
  /// If `mode` is provided as either HtmlEscapeMode.attribute or HtmlEscapeMode.element, only the corresponding subset of HTML characters is escaped. The default is to escape all HTML characters.
  HtmlEscape([ HtmlEscapeMode mode = HtmlEscapeMode.unknown ]);

  /// Converts `input` and returns the result of the conversion.
  String convert(String text);

  /// The HtmlEscapeMode used by the converter.
  HtmlEscapeMode mode;

  /// Starts a chunked conversion.
  ///
  /// The returned sink serves as input for the long-running conversion. The given `sink` serves as output.
  StringConversionSink startChunkedConversion(Sink<String> sink);

}
