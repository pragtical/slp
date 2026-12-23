import std.conv;
/// Parses an `enum` type from a string representing an enum member name.
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount)(ref Source source);
/// Parses an `enum` type from a string representing an enum member name.
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount)(ref scope Source s);
/// Parses an `enum` type from a string representing an enum member name.
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount)(ref Source source, uint radix);

/// Parses an `enum` type from a string representing an enum member name.
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount)(ref Source s);

/// Parses a floating point number from a character range.
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount)(ref Source source);

/// Parses one character from a character range.
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount)(ref Source s);

/// Parses one character from a character range.
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount)(ref Source s);

/// Parses `typeof(null)` from a character range if the range spells `"null"`. This function is case insensitive.
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount)(ref Source s);

/// Parses an array from a string given the left bracket (default `'['`), right bracket (default `']'`), and element separator (by default `','`). A trailing separator is allowed.
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount);

/// Parses an array from a string given the left bracket (default `'['`), right bracket (default `']'`), and element separator (by default `','`). A trailing separator is allowed.
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount);

/// Parses an associative array from a string given the left bracket (default `'['`), right bracket (default `']'`), key-value separator (default `':'`), and element seprator (by default `','`).
auto parse(Target, Source, Flag!"doCount" doCount = No.doCount);
/// Read a single element from the input range and convert it to the requested target type.
auto parseElement(Target, Source, Flag!"doCount" doCount = No.doCount)(ref Source s);
/// Read a single element from the input range and convert it to the requested target type.
auto parseElement(Target, Source, Flag!"doCount" doCount = No.doCount)(ref Source s);
/// Read a single element from the input range and convert it to the requested target type.
auto parseElement(Target, Source, Flag!"doCount" doCount = No.doCount)(ref Source s);

/// Convenience functions for converting one or more arguments of any type into _text (the three character widths).
string text(T...)(T args);
/// Convert and concatenate the arguments as wide-character text. `wtext` returns UTF-16 and `dtext` returns UTF-32. `wtext(int.max) == "2147483647"w`.
wstring wtext(T...)(T args);
/// Convert and concatenate the arguments as wide-character text. `wtext` returns UTF-16 and `dtext` returns UTF-32. `dtext(42, ' ', 1.5, ": xyz") == "42 1.5: xyz"d`.
dstring dtext(T...)(T args);

/// Convenience functions for writing arguments to an output range as text.
void writeText(Sink, T...)(ref Sink sink, T args);
/// Append the textual representation of the arguments to a wide-character output range.
void writeWText(Sink, T...)(ref Sink sink, T args);
/// Append the textual representation of the arguments to a wide-character output range.
void writeDText(Sink, T...)(ref Sink sink, T args);
/// Send the text representation of a value to an output range without building an intermediate string.
void toTextRange(T, W)(T value, W writer);

/// Returns the corresponding _unsigned value for `x` (e.g.
auto unsigned(T)(T x);

/// Returns the corresponding _unsigned value for `x` (e.g.
auto unsigned(T)(T x);

/// Returns the corresponding _signed value for `x` (e.g.
auto signed(T)(T x);

/// Convert integer to a range of characters. Intended to be lightweight and fast.
auto toChars(ubyte radix = 10, Char = char, LetterCase letterCase = LetterCase.lower, T)(T value);
