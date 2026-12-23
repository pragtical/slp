/// Text stored by the host string add-on. The default implementation uses byte offsets.
/// Available when the host registers this SDK add-on.
class string {
  /// Returns the length of the string.
  uint length();

  /// Sets the length of the string.
  void resize(uint);

  /// Returns true if the string is empty, i.e. the length is zero.
  bool isEmpty();

  /// Returns a string with the content starting at start and the number of bytes given by
  /// count. The default arguments will return the whole string as the new string.
  string substr(uint start = 0, int count = -1);

  /// Inserts another string other at position pos in the original string.
  void insert(uint pos, const string &in other);

  /// Erases a range of characters from the string, starting at position pos and counting
  /// count characters.
  void erase(uint pos, int count = -1);

  /// Find the first occurrence of the value str in the string, starting at start. If no
  /// occurrence is found a negative value will be returned.
  int findFirst(const string &in str, uint start = 0);

  /// Find the last occurrence of the value str in the string. If start is informed the search
  /// will begin at that position, i.e. any potential occurrence after that position will not
  /// be searched. If no occurrence is found a negative value will be returned.
  int findLast(const string &in str, int start = -1);

  /// Search forward from `start` for any character in `chars`. Returns the matching index or
  /// `-1`.
  int findFirstOf(const string &in chars, int start = 0);

  /// Find the first character outside `chars` at or after `start`. Use this to skip a run of
  /// separators. Returns `-1` if none remains.
  int findFirstNotOf(const string &in chars, int start = 0);

  /// Search backward for a character in `chars`. The default start searches from the end.
  /// Returns `-1` if no character matches.
  int findLastOf(const string &in chars, int start = -1);

  /// Search backward for a character outside `chars`. The default start searches from the
  /// end. Returns `-1` if all characters belong to the set.
  int findLastNotOf(const string &in chars, int start = -1);

  /// Search using ECMAScript regular expression syntax. Supply `lengthOfMatch` to obtain the
  /// match length. Offsets count bytes, including in UTF-8 text.
  int regexFind(const string &in regex, uint start = 0, uint &out lengthOfMatch = void);

  /// Splits the string in smaller strings where the delimiter is found.
  array<string>@ split(const string &in delimiter);
}

/// Concatenates the strings in the array into a large string, separated by the delimiter.
string join(const array<string> &in arr, const string &in delimiter);

/// Parses the string for subsequent values of the type matching the type of each argument.
/// All primitive types and the string type are supported. Returns the number of values that
/// were successfully parsed.
uint scan(const string&in str, ?&out ...);

/// Parse a signed decimal or hexadecimal integer. Pass 10 or 16 for `base` and check
/// `byteCount` to see how much input was consumed.
int64 parseInt(const string &in str, uint base = 10, uint &out byteCount = 0);

/// Parse an unsigned integer. Use base 16 for hexadecimal text. If you require a complete
/// match, compare `byteCount` with the input length.
uint64 parseUInt(const string &in str, uint base = 10, uint &out byteCount = 0);

/// Parses the string for a floating point value. If byteCount is provided it will be set to
/// the number of bytes that were considered as part of the value.
double parseFloat(const string &in, uint &out byteCount = 0);

/// Formats a string with multiple values. The logic will replace each {} found in the fmt
/// string with the corresponding argument. Arguments can be given as any of the primitive
/// types or the the string type.
string format(const string&in fmt, const ?&in ...);

/// Format a signed integer as text. Use `width` to align a column of values. Omit the
/// options and width for ordinary decimal output.
string formatInt(int64 val, const string &in options = '', uint width = 0);

/// Format an unsigned integer, including values beyond the signed range. Supply `width` to
/// set the minimum field width.
string formatUInt(uint64 val, const string &in options = '', uint width = 0);

/// Format a floating-point value with the requested field width and precision. Use
/// `precision` to control the digits displayed after the decimal point.
string formatFloat(double val, const string &in options = '', uint width = 0, uint precision = 0);
