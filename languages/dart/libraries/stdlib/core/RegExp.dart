/// A regular expression pattern.
///
/// Regular expressions (abbreviated as regex or regexp) consist of a sequence of characters that specify a match-checking algorithm for text inputs. Applying a regexp to an input text results either in the regexp matching, or accepting, the text, or the text being rejected. When the regexp matches the text, it further provides some information about how it matched the text.
class RegExp implements Pattern {

  /// Constructs a regular expression.
  ///
  /// Throws a FormatException if `source` does not follow valid regular expression syntax.
  RegExp(String source, { bool multiLine = false, bool caseSensitive = true, bool unicode = false, bool dotAll = false, });

  /// Matches this pattern against the string repeatedly.
  ///
  /// If `start` is provided, matching will start at that index.
  Iterable<RegExpMatch> allMatches(String input, [ int start = 0 ]);

  /// Creates regular expression syntax that matches the input `text`.
  ///
  /// If `text` contains regular expression reserved characters, the resulting regular expression matches those characters literally. If `text` contains no regular expression reserved characters, Dart returns the expression unmodified.
  static String escape(String text);

  /// Finds the first match of the regular expression in the string `input`.
  ///
  /// Returns `null` if there is no match.
  RegExpMatch? firstMatch(String input);

  /// Checks whether this regular expression has a match in the `input`.
  bool hasMatch(String input);

  /// Whether this regular expression is case sensitive.
  ///
  /// If the regular expression is not case sensitive, it will match an input letter with a pattern letter even if the two letters are different case versions of the same letter.
  bool isCaseSensitive;

  /// Whether "." in this regular expression matches line terminators.
  ///
  /// When false, the "." character matches a single character, unless that character terminates a line. When true, then the "." character will match any single character including line terminators.
  bool isDotAll;

  /// Whether this regular expression matches multiple lines.
  ///
  /// If the regexp does match multiple lines, the "^" and "$" characters match the beginning and end of lines. If not, the characters match the beginning and end of the input.
  bool isMultiLine;

  /// Whether this regular expression uses Unicode mode.
  ///
  /// In Unicode mode, Dart treats UTF-16 surrogate pairs in the original string as a single code point and will not match each code unit in the pair separately. Otherwise, Dart treats the target string as a sequence of individual code units and does not treat surrogates as special.
  bool isUnicode;

  /// The regular expression pattern source of this `RegExp`.
  String pattern;

  /// Finds the string of the first match of this regular expression in `input`.
  ///
  /// Searches for a match for this regular expression in `input`, just like firstMatch, but returns only the matched substring if a match is found, not a RegExpMatch.
  String? stringMatch(String input);

}
