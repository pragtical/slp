import std.ascii;

/// Params: c = The character to test. Returns: Whether `c` is a letter or a number (0 .. 9, a .. z, A .. Z).
bool isAlphaNum(dchar c);

/// Params: c = The character to test. Returns: Whether `c` is an ASCII letter (A .. Z, a .. z).
bool isAlpha(dchar c);

/// Params: c = The character to test. Returns: Whether `c` is a lowercase ASCII letter (a .. z).
bool isLower(dchar c);

/// Params: c = The character to test. Returns: Whether `c` is an uppercase ASCII letter (A .. Z).
bool isUpper(dchar c);

/// Params: c = The character to test. Returns: Whether `c` is a digit (0 .. 9).
bool isDigit(dchar c);

/// Params: c = The character to test. Returns: Whether `c` is a digit in base 8 (0 .. 7).
bool isOctalDigit(dchar c);

/// Params: c = The character to test. Returns: Whether `c` is a digit in base 16 (0 .. 9, A .. F, a .. f).
bool isHexDigit(dchar c);

/// Params: c = The character to test. Returns: Whether or not `c` is a whitespace character. That includes the space, tab, vertical tab, form feed, carriage return, and linefeed characters.
bool isWhite(dchar c);

/// Params: c = The character to test. Returns: Whether `c` is a control character.
bool isControl(dchar c);

/// Params: c = The character to test. Returns: Whether or not `c` is a punctuation character. That includes all ASCII characters which are not control characters, letters, digits, or whitespace.
bool isPunctuation(dchar c);

/// Params: c = The character to test. Returns: Whether or not `c` is a printable character other than the space character.
bool isGraphical(dchar c);

/// Params: c = The character to test. Returns: Whether or not `c` is a printable character - including the space character.
bool isPrintable(dchar c);

/// Params: c = The character to test. Returns: Whether or not `c` is in the ASCII character set - i.e. in the range 0 .. 0x7F.
bool isASCII(dchar c);

/// Converts an ASCII letter to lowercase.
auto toLower(C)(C c);

/// Converts an ASCII letter to uppercase.
auto toUpper(C)(C c);
