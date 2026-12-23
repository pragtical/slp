import std.string;

/// Searches for a character in a string or range.
ptrdiff_t indexOf(Range)(Range s, dchar c, CaseSensitive cs = Yes.caseSensitive);

/// Searches for a character in a string or range.
ptrdiff_t indexOf(C)(scope const(C)[] s, dchar c, CaseSensitive cs = Yes.caseSensitive);

/// Searches for a character in a string or range.
ptrdiff_t indexOf(Range)(Range s, dchar c, size_t startIdx, CaseSensitive cs = Yes.caseSensitive);

/// Searches for a character in a string or range.
ptrdiff_t indexOf(C)(scope const(C)[] s, dchar c, size_t startIdx, CaseSensitive cs = Yes.caseSensitive);

/// Searches for a substring in a string or range.
ptrdiff_t indexOf(Range, Char)(Range s, const(Char)[] sub);

/// Searches for a substring in a string or range.
ptrdiff_t indexOf(Range, Char)(Range s, const(Char)[] sub, in CaseSensitive cs);

/// Searches for a substring in a string or range.
ptrdiff_t indexOf(Char1, Char2);

/// Searches for a substring in a string or range.
ptrdiff_t indexOf(Char1, Char2);
/// Searches for a character in a string or range. `indexOf(s, 'W') == 6`.
ptrdiff_t indexOf(Range, Char)(auto ref Range s, const(Char)[] sub);
/// Searches for a character in a string or range. `indexOf(s, 'W') == 6`.
ptrdiff_t indexOf(Range, Char);

/// Searches for the last occurrence of a character in a string.
ptrdiff_t lastIndexOf(Char);

/// Searches for the last occurrence of a character in a string.
ptrdiff_t lastIndexOf(Char);

/// Searches for the last occurrence of a substring in a string.
ptrdiff_t lastIndexOf(Char1, Char2);

/// Searches for the last occurrence of a substring in a string.
ptrdiff_t lastIndexOf(Char1, Char2);

/// Searches the string `haystack` for one of the characters in `needles` starting at index `startIdx`. If `startIdx` is not given, it defaults to 0.
ptrdiff_t indexOfAny(Char,Char2);

/// Searches the string `haystack` for one of the characters in `needles` starting at index `startIdx`. If `startIdx` is not given, it defaults to 0.
ptrdiff_t indexOfAny(Char,Char2);

/// Searches `haystack` for the last occurrence of any of the characters in `needles`.
ptrdiff_t lastIndexOfAny(Char,Char2);

/// Searches `haystack` for the last occurrence of any of the characters in `needles`.
ptrdiff_t lastIndexOfAny(Char,Char2);

/// Searches `haystack` for a character not in `needles`.
ptrdiff_t indexOfNeither(Char,Char2);

/// Searches `haystack` for a character not in `needles`.
ptrdiff_t indexOfNeither(Char,Char2);

/// Searches for the last character in `haystack` that is not in `needles`.
ptrdiff_t lastIndexOfNeither(Char,Char2);

/// Searches for the last character in `haystack` that is not in `needles`.
ptrdiff_t lastIndexOfNeither(Char,Char2);

/// Returns the _representation of a string, which has the same type as the string except the character type is replaced by `ubyte`, `ushort`, or `uint` depending on the character width.
auto representation(Char)(Char[] s);

/// Capitalize the first character of `s` and convert the rest of `s` to lowercase.
S capitalize(S)(S input);
/// Capitalize the first character of `s` and convert the rest of `s` to lowercase. `capitalize("hello") == "Hello"`.
auto capitalize(S)(auto ref S s);
/// Split text at line boundaries. Use the line terminator option when the original endings must be retained. `splitLines(s) == ["Hello", "my", "name", "is"]`.
C[][] splitLines(C)(C[] s, KeepTerminator keepTerm = No.keepTerminator);

/// Split an array or slicable range of characters into a range of lines using `'\r'`, `'\n'`, `'\v'`, `'\f'`, `"\r\n"`, `lineSep, std,uni`, `paraSep, std,uni` and `'\u0085'` (NEL) as delimiters. If `keepTerm` is set to `Yes.keepTerminator`, then the delimiter is included in the slices returned.
auto lineSplitter(KeepTerminator keepTerm = No.keepTerminator, Range)(Range r);

/// Split an array or slicable range of characters into a range of lines using `'\r'`, `'\n'`, `'\v'`, `'\f'`, `"\r\n"`, `lineSep, std,uni`, `paraSep, std,uni` and `'\u0085'` (NEL) as delimiters. If `keepTerm` is set to `Yes.keepTerminator`, then the delimiter is included in the slices returned.
auto lineSplitter(KeepTerminator keepTerm = No.keepTerminator, C)(C[] r);

/// Strips leading whitespace (as defined by `isWhite, std,uni`) or as specified in the second argument.
auto stripLeft(Range)(Range input);
/// Strips leading whitespace (as defined by `isWhite, std,uni`) or as specified in the second argument. `stripLeft(" hello world ") ==`.
auto stripLeft(Range)(auto ref Range str);
/// Strips leading whitespace (as defined by `isWhite, std,uni`) or as specified in the second argument. `stripLeft(" hello world ") ==`.
auto stripLeft(Range, Char)(Range input, const(Char)[] chars);

/// Strips trailing whitespace (as defined by `isWhite, std,uni`) or as specified in the second argument.
auto stripRight(Range)(Range str);
/// Strips trailing whitespace (as defined by `isWhite, std,uni`) or as specified in the second argument. `stripRight(" hello world ") ==`.
auto stripRight(Range)(auto ref Range str);
/// Strips trailing whitespace (as defined by `isWhite, std,uni`) or as specified in the second argument. `stripRight(" hello world ") ==`.
auto stripRight(Range, Char)(Range str, const(Char)[] chars);

/// Strips both leading and trailing whitespace (as defined by `isWhite, std,uni`) or as specified in the second argument.
auto strip(Range)(Range str);
/// Strips both leading and trailing whitespace (as defined by `isWhite, std,uni`) or as specified in the second argument. `strip(" hello world ") ==`.
auto strip(Range)(auto ref Range str);
/// Strips both leading and trailing whitespace (as defined by `isWhite, std,uni`) or as specified in the second argument. `strip(" hello world ") ==`.
auto strip(Range, Char)(Range str, const(Char)[] chars);
/// Strips both leading and trailing whitespace (as defined by `isWhite, std,uni`) or as specified in the second argument. `strip(" hello world ") ==`.
auto strip(Range, Char)(Range str, const(Char)[] leftChars, const(Char)[] rightChars);

/// If `str` ends with `delimiter`, then `str` is returned without `delimiter` on its end. If it `str` does `not` end with `delimiter`, then it is returned unchanged.
Range chomp(Range)(Range str);

/// If `str` ends with `delimiter`, then `str` is returned without `delimiter` on its end. If it `str` does `not` end with `delimiter`, then it is returned unchanged.
Range chomp(Range, C2)(Range str, const(C2)[] delimiter);

/// If `str` starts with `delimiter`, then the part of `str` following `delimiter` is returned. If `str` does `not` start with
Range chompPrefix(Range, C2)(Range str, const(C2)[] delimiter);

/// Returns `str` without its last character, if there is one. If `str` ends with `"\r\n"`, then both are removed. If `str` is empty, then it is returned unchanged.
Range chop(Range)(Range str);

/// Left justify `s` in a field `width` characters wide. `fillChar` is the character that will be used to fill up the space in the field that `s` doesn't fill.
S leftJustify(S)(S s, size_t width, dchar fillChar = ' ');

/// Left justify `s` in a field `width` characters wide. `fillChar` is the character that will be used to fill up the space in the field that `s` doesn't fill.
auto leftJustifier(Range)(Range r, size_t width, dchar fillChar = ' ');
/// Left justify `s` in a field `width` characters wide. `fillChar` is the character that will be used to fill up the space in the field that `s` doesn't fill.
auto leftJustifier(Range)(auto ref Range r, size_t width, dchar fillChar = ' ');

/// Right justify `s` in a field `width` characters wide. `fillChar` is the character that will be used to fill up the space in the field that `s` doesn't fill.
S rightJustify(S)(S s, size_t width, dchar fillChar = ' ');

/// Right justify `s` in a field `width` characters wide. `fillChar` is the character that will be used to fill up the space in the field that `s` doesn't fill.
auto rightJustifier(Range)(Range r, size_t width, dchar fillChar = ' ');
/// Right justify `s` in a field `width` characters wide. `fillChar` is the character that will be used to fill up the space in the field that `s` doesn't fill.
auto rightJustifier(Range)(auto ref Range r, size_t width, dchar fillChar = ' ');

/// Center `s` in a field `width` characters wide. `fillChar` is the character that will be used to fill up the space in the field that `s` doesn't fill.
S center(S)(S s, size_t width, dchar fillChar = ' ');

/// Center justify `r` in a field `width` characters wide. `fillChar` is the character that will be used to fill up the space in the field that `r` doesn't fill.
auto centerJustifier(Range)(Range r, size_t width, dchar fillChar = ' ');
/// Center justify `r` in a field `width` characters wide. `fillChar` is the character that will be used to fill up the space in the field that `r` doesn't fill.
auto centerJustifier(Range)(auto ref Range r, size_t width, dchar fillChar = ' ');

/// Replace each tab character in `s` with the number of spaces necessary to align the following character at the next tab stop.
auto detab(Range)(auto ref Range s, size_t tabSize = 8);

/// Replace each tab character in `r` with the number of spaces necessary to align the following character at the next tab stop.
auto detabber(Range)(Range r, size_t tabSize = 8);

/// Replace each tab character in `r` with the number of spaces necessary to align the following character at the next tab stop.
auto detabber(Range)(auto ref Range r, size_t tabSize = 8);

/// Replaces spaces in `s` with the optimal number of tabs. All spaces and tabs at the end of a line are removed.
auto entab(Range)(Range s, size_t tabSize = 8);
/// Replaces spaces in `s` with the optimal number of tabs. All spaces and tabs at the end of a line are removed. `entab("a") == "a"`.
auto entab(Range)(auto ref Range s, size_t tabSize = 8);

/// Replaces spaces in range `r` with the optimal number of tabs. All spaces and tabs at the end of a line are removed.
auto entabber(Range)(Range r, size_t tabSize = 8);
/// Replaces spaces in range `r` with the optimal number of tabs. All spaces and tabs at the end of a line are removed.
auto entabber(Range)(auto ref Range r, size_t tabSize = 8);

/// Replaces the characters in `str` which are keys in `transTable` with their corresponding values in `transTable`. `transTable` is an AA where its keys are `dchar` and its values are either `dchar` or some type of string. Also, if `toRemove` is given, the characters in it are removed from `str` prior to translation. `str` itself is unaltered. A copy with the changes is returned.
C1[] translate(C1, C2 = immutable char);

/// Replaces the characters in `str` which are keys in `transTable` with their corresponding values in `transTable`. `transTable` is an AA where its keys are `dchar` and its values are either `dchar` or some type of string. Also, if `toRemove` is given, the characters in it are removed from `str` prior to translation. `str` itself is unaltered. A copy with the changes is returned.
C1[] translate(C1, S, C2 = immutable char);

/// This is an overload of `translate` which takes an existing buffer to write the contents to.
void translate(C1, C2 = immutable char, Buffer);

/// This is an overload of `translate` which takes an existing buffer to write the contents to.
void translate(C1, S, C2 = immutable char, Buffer);
/// Replaces the characters in `str` which are keys in `transTable` with their corresponding values in `transTable`. `transTable` is an AA where its keys are `dchar` and its values are either `dchar` or some type of string. Also, if `toRemove` is given, the characters in it are removed from `str` prior to translation. `str` itself is unaltered. A copy with the changes is returned. `translate("hello world", transTable1) == "h5ll7 w7rld"`.
C[] translate(C = immutable char);

/// Do same thing as `makeTransTable` but allocate the translation table on the GC heap.
string makeTrans(scope const(char)[] from, scope const(char)[] to);

/// Construct 256 character translation table, where characters in from[] are replaced by corresponding characters in to[].
char[256] makeTransTable(scope const(char)[] from, scope const(char)[] to);
/// Replaces the characters in `str` which are keys in `transTable` with their corresponding values in `transTable`. `transTable` is an AA where its keys are `dchar` and its values are either `dchar` or some type of string. Also, if `toRemove` is given, the characters in it are removed from `str` prior to translation. `str` itself is unaltered. A copy with the changes is returned. `translate("hello world", transTable1) == "h5ll7 w7rld"`.
void translate(C = immutable char, Buffer);

/// Return string that is the 'successor' to s[]. If the rightmost character is a-zA-Z0-9, it is incremented within its case or digits. If it generates a carry, the process is repeated with the one to its immediate left.
S succ(S)(S s);

/// Replaces the characters in `str` which are in `from` with the the corresponding characters in `to` and returns the resulting string.
C1[] tr(C1, C2, C3, C4 = immutable char);

/// Takes a string `s` and determines if it represents a number. This function also takes an optional parameter, `bAllowSep`, which will accept the separator characters `','` and `'__'` within the string. But these characters should be stripped from the string before using any of the conversion functions like `to!int()`, `to!float()`, and etc else an error will occur.
bool isNumeric(S)(S s, bool bAllowSep = false);

/// Soundex algorithm.
char[4] soundexer(Range)(Range str);

/// Soundex algorithm.
char[4] soundexer(Range)(auto ref Range str);

/// Like `soundexer`, but with different parameters and return value.
char[] soundex(scope const(char)[] str, return scope char[] buffer = null);

/// Construct an associative array consisting of all abbreviations that uniquely map to the strings in values.
string[string] abbrev(string[] values);

/// Compute _column number at the end of the printed form of the string, assuming the string starts in the leftmost _column, which is numbered starting from 0.
size_t column(Range)(Range str, in size_t tabsize = 8);
/// Compute _column number at the end of the printed form of the string, assuming the string starts in the leftmost _column, which is numbered starting from 0. `column("1234 ") == 5`.
size_t column(Range)(auto ref Range str, in size_t tabsize = 8);

/// Wrap text into a paragraph.
S wrap(S);

/// Removes one level of indentation from a multi-line string.
S outdent(S)(S str);

/// Removes one level of indentation from an array of single-line strings.
S[] outdent(S)(return scope S[] lines);

/// Assume the given array of integers `arr` is a well-formed UTF string and return it typed as a UTF string.
auto assumeUTF(T)(T[] arr);
