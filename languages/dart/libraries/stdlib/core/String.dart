/// A sequence of UTF-16 code units.
///
/// Strings are mainly used to represent text. A character may be represented by multiple code points, each code point consisting of one or two code units. For example, the Papua New Guinea flag character requires four code units to represent two code points, but should be treated like a single character: "🇵🇬". Platforms that do not support the flag character may show the letters "PG" instead. If the code points are swapped, it instead becomes the Guadeloupe flag "🇬🇵" ("GP").
class String implements Comparable, Pattern {

  /// Allocates a new string containing the specified `charCode`.
  ///
  /// If the `charCode` can be represented by a single UTF-16 code unit, the new string contains a single code unit. Otherwise, the length is 2 and the code units form a surrogate pair. See documentation for fromCharCodes.
  String.fromCharCode(int charCode);

  /// Allocates a new string containing the specified `charCodes`.
  ///
  /// The `charCodes` can be both UTF-16 code units and runes. If a char-code value is 16-bit, it is used as a code unit:
  String.fromCharCodes(Iterable<int> charCodes, [ int start = 0, int? end ]);

  /// Value for `name` in the compilation configuration environment declaration.
  ///
  /// The compilation configuration environment is provided by the surrounding tools which are compiling or running the Dart program. The environment is a mapping from a set of string keys to their associated string value. The string value, or lack of a value, associated with a `name` must be consistent across all calls to `String.fromEnvironment`, int.fromEnvironment, bool.fromEnvironment and bool.hasEnvironment in a single program.
  String.fromEnvironment(String name, { String defaultValue = "", });

  /// Returns the 16-bit UTF-16 code unit at the given `index`.
  int codeUnitAt(int index);

  /// An unmodifiable list of the UTF-16 code units of this string.
  List<int> codeUnits;

  /// Compares this string to `other`.
  ///
  /// Returns a negative value if `this` is ordered before `other`, a positive value if `this` is ordered after `other`, or zero if `this` and `other` are equivalent.
  int compareTo(String other);

  /// Whether this string contains a match of `other`.
  ///
  /// Example:
  bool contains(Pattern other, [ int startIndex = 0 ]);

  /// Whether this string ends with `other`.
  ///
  /// For example:
  bool endsWith(String other);

  /// A hash code derived from the code units of the string.
  ///
  /// This is compatible with operator ==. Strings with the same sequence of code units have the same hash code.
  int hashCode;

  /// Returns the position of the first match of `pattern` in this string, starting at `start`, inclusive:
  ///
  /// Returns -1 if no match is found:
  int indexOf(Pattern pattern, [ int start = 0 ]);

  /// Whether this string is empty.
  bool isEmpty;

  /// Whether this string is not empty.
  bool isNotEmpty;

  /// The starting position of the last match `pattern` in this string.
  ///
  /// Finds a match of pattern by searching backward starting at `start`:
  int lastIndexOf(Pattern pattern, [ int? start ]);

  /// The length of the string.
  ///
  /// Returns the number of UTF-16 code units in this string. The number of runes might be fewer if the string contains characters outside the Basic Multilingual Plane (plane 0):
  int length;

  /// Creates a new string by concatenating this string with itself a number of times.
  ///
  /// The result of `str * n` is equivalent to `str + str + ...`(n times)`... + str`.
  String operator *(int times);

  /// Creates a new string by concatenating this string with `other`.
  ///
  /// Example:
  String operator +(String other);

  /// Whether `other` is a `String` with the same sequence of code units.
  ///
  /// This method compares each individual code unit of the strings. It does not check for Unicode equivalence. For example, both the following strings represent the string 'Amélie', but due to their different encoding, are not equal:
  bool operator ==(Object other);

  /// The character (as a single-code-unit String) at the given `index`.
  ///
  /// The returned string represents exactly one UTF-16 code unit, which may be half of a surrogate pair. A single member of a surrogate pair is an invalid UTF-16 string:
  String operator [](int index);

  /// Pads this string on the left if it is shorter than `width`.
  ///
  /// Returns a new string that prepends `padding` onto this string one time for each position the length is less than `width`.
  String padLeft(int width, [ String padding = ' ' ]);

  /// Pads this string on the right if it is shorter than `width`.
  ///
  /// Returns a new string that appends `padding` after this string one time for each position the length is less than `width`.
  String padRight(int width, [ String padding = ' ' ]);

  /// Replaces all substrings that match `from` with `replace`.
  ///
  /// Creates a new string in which the non-overlapping substrings matching `from` (the ones iterated by `from.allMatches(thisString)`) are replaced by the literal string `replace`.
  String replaceAll(Pattern from, String replace);

  /// Replace all substrings that match `from` by a computed string.
  ///
  /// Creates a new string in which the non-overlapping substrings that match `from` (the ones iterated by `from.allMatches(thisString)`) are replaced by the result of calling `replace` on the corresponding Match object.
  String replaceAllMapped(Pattern from, String replace( Match match ));

  /// Creates a new string with the first occurrence of `from` replaced by `to`.
  ///
  /// Finds the first match of `from` in this string, starting from `startIndex`, and creates a new string where that match is replaced with the `to` string.
  String replaceFirst(Pattern from, String to, [ int startIndex = 0 ]);

  /// Replace the first occurrence of `from` in this string.
  ///
  /// Returns a new string, which is this string except that the first match of `from`, starting from `startIndex`, is replaced by the result of calling `replace` with the match object.
  String replaceFirstMapped(Pattern from, String replace( Match match ), [ int startIndex = 0 ]);

  /// Replaces the substring from `start` to `end` with `replacement`.
  ///
  /// Creates a new string equivalent to:
  String replaceRange(int start, int? end, String replacement);

  /// An Iterable of Unicode code-points of this string.
  ///
  /// If the string contains surrogate pairs, they are combined and returned as one integer by this iterator. Unmatched surrogate halves are treated like valid 16-bit code-units.
  Runes runes;

  /// Splits the string at matches of `pattern` and returns a list of substrings.
  ///
  /// Finds all the matches of `pattern` in this string, as by using Pattern.allMatches, and returns the list of the substrings between the matches, before the first match, and after the last match.
  List<String> split(Pattern pattern);

  /// Splits the string, converts its parts, and combines them into a new string.
  ///
  /// The `pattern` is used to split the string into parts and separating matches. Each match of Pattern.allMatches of `pattern` on this string is used as a match, and the substrings between the end of one match (or the start of the string) and the start of the next match (or the end of the string) is treated as a non-matched part. (There is no omission of leading or trailing empty matchs, like in split, all matches and parts between the are included.)
  String splitMapJoin(Pattern pattern, { String onMatch( Match )?, String onNonMatch( String )?, });

  /// Whether this string starts with a match of `pattern`.
  ///
  /// If `index` is provided, this method checks if the substring starting at that index starts with a match of `pattern`:
  bool startsWith(Pattern pattern, [ int index = 0 ]);

  /// The substring of this string from `start`, inclusive, to `end`, exclusive.
  ///
  /// Example:
  String substring(int start, [ int? end ]);

  /// Converts all characters in this string to lower case.
  ///
  /// If the string is already in all lower case, this method returns `this`.
  String toLowerCase();

  /// Converts all characters in this string to upper case.
  ///
  /// If the string is already in all upper case, this method returns `this`.
  String toUpperCase();

  /// The string without any leading and trailing whitespace.
  ///
  /// If the string contains leading or trailing whitespace, a new string with no leading and no trailing whitespace is returned:
  String trim();

  /// The string without any leading whitespace.
  ///
  /// As trim, but only removes leading whitespace.
  String trimLeft();

  /// The string without any trailing whitespace.
  ///
  /// As trim, but only removes trailing whitespace.
  String trimRight();

}
