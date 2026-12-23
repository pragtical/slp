using Microsoft.VisualBasic;

/// <summary>The `Strings` module contains procedures used to perform string operations.</summary>
public class Strings {

  /// <summary>Returns an integer value representing the character code corresponding to a character.</summary>
  /// <param name="String">Required. Any valid `Char` or `String` expression. If `String` is a `String` expression, only the first character of the string is used for input. If `String` is `Nothing` or contains no characters, an `System.ArgumentException` error occurs.</param>
  /// <returns>The character code corresponding to a character.</returns>
  public static int Asc(char String);

  /// <summary>Returns an integer value representing the character code corresponding to a character.</summary>
  /// <param name="String">Required. Any valid `Char` or `String` expression. If `String` is a `String` expression, only the first character of the string is used for input. If `String` is `Nothing` or contains no characters, an `System.ArgumentException` error occurs.</param>
  /// <returns>The character code corresponding to a character.</returns>
  public static int Asc(string String);

  /// <summary>Returns an integer value representing the character code corresponding to a character.</summary>
  /// <param name="String">Required. Any valid `Char` or `String` expression. If `String` is a `String` expression, only the first character of the string is used for input. If `String` is `Nothing` or contains no characters, an `System.ArgumentException` error occurs.</param>
  /// <returns>The character code corresponding to a character.</returns>
  public static int AscW(char String);

  /// <summary>Returns an integer value representing the character code corresponding to a character.</summary>
  /// <param name="String">Required. Any valid `Char` or `String` expression. If `String` is a `String` expression, only the first character of the string is used for input. If `String` is `Nothing` or contains no characters, an `System.ArgumentException` error occurs.</param>
  /// <returns>The character code corresponding to a character.</returns>
  public static int AscW(string String);

  /// <summary>Returns the character associated with the specified character code.</summary>
  /// <param name="CharCode">Required. An `Integer` expression representing the `code point`, or character code, for the character.</param>
  /// <exception cref="T:System.ArgumentException">`CharCode` &lt; 0 or &gt; 255 for `Chr`.</exception>
  /// <returns>The character associated with the specified character code.</returns>
  public static char Chr(int CharCode);

  /// <summary>Returns the character associated with the specified character code.</summary>
  /// <param name="CharCode">Required. An `Integer` expression representing the `code point`, or character code, for the character.</param>
  /// <exception cref="T:System.ArgumentException">`CharCode` &lt; -32768 or &gt; 65535 for `ChrW`.</exception>
  /// <returns>The character associated with the specified character code.</returns>
  public static char ChrW(int CharCode);

  /// <summary>Returns a zero-based array containing a subset of a `String` array based on specified filter criteria.</summary>
  /// <param name="Source">Required. One-dimensional array of strings to be searched.</param>
  /// <param name="Match">Required. String to search for.</param>
  /// <param name="Include">Optional. `Boolean` value indicating whether to return substrings that include or exclude `Match`. If `Include` is `True`, the `Filter` function returns the subset of the array that contains `Match` as a substring. If `Include` is `False`, the `Filter` function returns the subset of the array that does not contain `Match` as a substring.</param>
  /// <param name="Compare">Optional. Numeric value indicating the kind of string comparison to use. See "Settings" for values.</param>
  /// <exception cref="T:System.ArgumentException">`Source` is `Nothing` or is not a one-dimensional array.</exception>
  /// <returns>A zero-based array containing a subset of a `String` array based on specified filter criteria.</returns>
  public static string[] Filter(object[] Source, string Match, bool Include = true, CompareMethod Compare = 0);

  /// <summary>Returns a zero-based array containing a subset of a `String` array based on specified filter criteria.</summary>
  /// <param name="Source">Required. One-dimensional array of strings to be searched.</param>
  /// <param name="Match">Required. String to search for.</param>
  /// <param name="Include">Optional. `Boolean` value indicating whether to return substrings that include or exclude `Match`. If `Include` is `True`, the `Filter` function returns the subset of the array that contains `Match` as a substring. If `Include` is `False`, the `Filter` function returns the subset of the array that does not contain `Match` as a substring.</param>
  /// <param name="Compare">Optional. Numeric value indicating the kind of string comparison to use. See "Settings" for values.</param>
  /// <exception cref="T:System.ArgumentException">`Source` is `Nothing` or is not a one-dimensional array.</exception>
  /// <returns>A zero-based array containing a subset of a `String` array based on specified filter criteria.</returns>
  public static string[] Filter(string[] Source, string Match, bool Include = true, CompareMethod Compare = 0);

  /// <summary>Returns a string formatted according to instructions contained in a format `String` expression.</summary>
  /// <param name="Expression">Required. Any valid expression.</param>
  /// <param name="Style">Optional. A valid named or user-defined format `String` expression.</param>
  /// <returns>A string formatted according to instructions contained in a format `String` expression.</returns>
  public static string Format(object Expression, string Style = "");

  /// <summary>Returns an expression formatted as a currency value using the currency symbol defined in the system control panel.</summary>
  /// <param name="Expression">Required. Expression to be formatted.</param>
  /// <param name="NumDigitsAfterDecimal">Optional. Numeric value indicating how many places are displayed to the right of the decimal. Default value is -1, which indicates that the computer's regional settings are used.</param>
  /// <param name="IncludeLeadingDigit">Optional. `Microsoft.VisualBasic.TriState` enumeration that indicates whether or not a leading zero is displayed for fractional values. See "Remarks" for values.</param>
  /// <param name="UseParensForNegativeNumbers">Optional. `Microsoft.VisualBasic.TriState` enumeration that indicates whether or not to place negative values within parentheses. See "Remarks" for values.</param>
  /// <param name="GroupDigits">Optional. `Microsoft.VisualBasic.TriState` enumeration that indicates whether or not numbers are grouped using the group delimiter specified in the computer's regional settings. See "Remarks" for values.</param>
  /// <exception cref="T:System.ArgumentException">Number of digits after decimal point is greater than 99.</exception>
  /// <exception cref="T:System.InvalidCastException">Type is not numeric.</exception>
  /// <returns>An expression formatted as a currency value using the currency symbol defined in the system control panel.</returns>
  public static string FormatCurrency(object Expression, int NumDigitsAfterDecimal = -1, TriState IncludeLeadingDigit = -2, TriState UseParensForNegativeNumbers = -2, TriState GroupDigits = -2);

  /// <summary>Returns a string expression representing a date/time value.</summary>
  /// <param name="Expression">Required. `Date` expression to be formatted.</param>
  /// <param name="NamedFormat">Optional. Numeric value that indicates the date/time format used. If omitted, `DateFormat.GeneralDate` is used.</param>
  /// <exception cref="T:System.ArgumentException">`NamedFormat` setting is not valid.</exception>
  /// <returns>A string expression representing a date/time value.</returns>
  public static string FormatDateTime(DateTime Expression, DateFormat NamedFormat = 0);

  /// <summary>Returns an expression formatted as a number.</summary>
  /// <param name="Expression">Required. Expression to be formatted.</param>
  /// <param name="NumDigitsAfterDecimal">Optional. Numeric value indicating how many places are displayed to the right of the decimal. The default value is -1, which indicates that the computer's regional settings are used.</param>
  /// <param name="IncludeLeadingDigit">Optional. `Microsoft.VisualBasic.TriState` constant that indicates whether a leading 0 is displayed for fractional values. See "Settings" for values.</param>
  /// <param name="UseParensForNegativeNumbers">Optional. `Microsoft.VisualBasic.TriState` constant that indicates whether to place negative values within parentheses. See "Settings" for values.</param>
  /// <param name="GroupDigits">Optional. `Microsoft.VisualBasic.TriState` constant that indicates whether or not numbers are grouped using the group delimiter specified in the locale settings. See "Settings" for values.</param>
  /// <exception cref="T:System.InvalidCastException">Type is not numeric.</exception>
  /// <returns>An expression formatted as a number.</returns>
  public static string FormatNumber(object Expression, int NumDigitsAfterDecimal = -1, TriState IncludeLeadingDigit = -2, TriState UseParensForNegativeNumbers = -2, TriState GroupDigits = -2);

  /// <summary>Returns an expression formatted as a percentage (that is, multiplied by 100) with a trailing % character.</summary>
  /// <param name="Expression">Required. Expression to be formatted.</param>
  /// <param name="NumDigitsAfterDecimal">Optional. Numeric value indicating how many places to the right of the decimal are displayed. Default value is -1, which indicates that the locale settings are used.</param>
  /// <param name="IncludeLeadingDigit">Optional. `Microsoft.VisualBasic.TriState` constant that indicates whether or not a leading zero displays for fractional values. See "Settings" for values.</param>
  /// <param name="UseParensForNegativeNumbers">Optional. `Microsoft.VisualBasic.TriState` constant that indicates whether or not to place negative values within parentheses. See "Settings" for values.</param>
  /// <param name="GroupDigits">Optional. `Microsoft.VisualBasic.TriState` constant that indicates whether or not numbers are grouped using the group delimiter specified in the locale settings. See "Settings" for values.</param>
  /// <exception cref="T:System.InvalidCastException">Type is not numeric.</exception>
  /// <returns>An expression formatted as a percentage (that is, multiplied by 100) with a trailing % character.</returns>
  public static string FormatPercent(object Expression, int NumDigitsAfterDecimal = -1, TriState IncludeLeadingDigit = -2, TriState UseParensForNegativeNumbers = -2, TriState GroupDigits = -2);

  /// <summary>Returns a `Char` value representing the character from the specified index in the supplied string.</summary>
  /// <param name="str">Required. Any valid `String` expression.</param>
  /// <param name="Index">Required. `Integer` expression. The (1-based) index of the character in `str` to be returned.</param>
  /// <exception cref="T:System.ArgumentException">`str` is `Nothing`, `Index` &lt; 1, or `Index` is greater than index of last character of `str`.</exception>
  /// <returns>`Char` value representing the character from the specified index in the supplied string.</returns>
  public static char GetChar(string str, int Index);

  /// <summary>Returns an integer specifying the start position of the first occurrence of one string within another.</summary>
  /// <param name="Start">Optional. Numeric expression that sets the starting position for each search. If omitted, search begins at the first character position. The start index is 1-based.</param>
  /// <param name="String1">Required. `String` expression being searched.</param>
  /// <param name="String2">Required. `String` expression sought.</param>
  /// <param name="Compare">Optional. Specifies the type of string comparison. If `Compare` is omitted, the `Option Compare` setting determines the type of comparison.</param>
  /// <exception cref="T:System.ArgumentException">`Start` &lt; 1.</exception>
  /// <returns>```If``InStr returns`````String1` is zero length or `Nothing```0`````String2` is zero length or `Nothing````start``````String2` is not found``0`````String2` is found within `String1``` Position where match begins`````Start` &gt; length of `String1```0```</returns>
  public static int InStr(int Start, string String1, string String2, CompareMethod Compare = 0);

  /// <summary>Returns an integer specifying the start position of the first occurrence of one string within another.</summary>
  /// <param name="String1">Required. `String` expression being searched.</param>
  /// <param name="String2">Required. `String` expression sought.</param>
  /// <param name="Compare">Optional. Specifies the type of string comparison. If `Compare` is omitted, the `Option Compare` setting determines the type of comparison.</param>
  /// <returns>```If``InStr returns`````String1` is zero length or `Nothing```0`````String2` is zero length or `Nothing```The starting position for the search, which defaults to the first character position.`````String2` is not found``0`````String2` is found within `String1```Position where match begins.```</returns>
  public static int InStr(string String1, string String2, CompareMethod Compare = 0);

  /// <summary>Returns the position of the first occurrence of one string within another, starting from the right side of the string.</summary>
  /// <param name="StringCheck">Required. String expression being searched.</param>
  /// <param name="StringMatch">Required. String expression being searched for.</param>
  /// <param name="Start">Optional. Numeric expression setting the one-based starting position for each search, starting from the left side of the string. If `Start` is omitted then -1 is used, meaning the search begins at the last character position. Search then proceeds from right to left.</param>
  /// <param name="Compare">Optional. Numeric value indicating the kind of comparison to use when evaluating substrings. If omitted, a binary comparison is performed. See Settings for values.</param>
  /// <exception cref="T:System.ArgumentException">`Start` = 0 or `Start` &lt; -1.</exception>
  /// <returns>```If``InStrRev returns`````StringCheck` is zero-length``0`````StringMatch` is zero-length```Start``````StringMatch` is not found``0`````StringMatch` is found within `StringCheck```Position at which the first match is found, starting with the right side of the string.`````Start` is greater than length of `StringMatch```0```</returns>
  public static int InStrRev(string StringCheck, string StringMatch, int Start = -1, CompareMethod Compare = 0);

  /// <summary>Returns a string created by joining a number of substrings contained in an array.</summary>
  /// <param name="SourceArray">Required. One-dimensional array containing substrings to be joined.</param>
  /// <param name="Delimiter">Optional. Any string, used to separate the substrings in the returned string. If omitted, the space character (" ") is used. If `Delimiter` is a zero-length string ("") or `Nothing`, all items in the list are concatenated with no delimiters.</param>
  /// <exception cref="T:System.ArgumentException">`SourceArray` is not one dimensional.</exception>
  /// <returns>A string created by joining a number of substrings contained in an array.</returns>
  public static string Join(object[] SourceArray, string Delimiter = " ");

  /// <summary>Returns a string created by joining a number of substrings contained in an array.</summary>
  /// <param name="SourceArray">Required. One-dimensional array containing substrings to be joined.</param>
  /// <param name="Delimiter">Optional. Any string, used to separate the substrings in the returned string. If omitted, the space character (" ") is used. If `Delimiter` is a zero-length string ("") or `Nothing`, all items in the list are concatenated with no delimiters.</param>
  /// <exception cref="T:System.ArgumentException">`SourceArray` is not one dimensional.</exception>
  /// <returns>A string created by joining a number of substrings contained in an array.</returns>
  public static string Join(string[] SourceArray, string Delimiter = " ");

  /// <summary>Returns a string or character converted to lowercase.</summary>
  /// <param name="Value">Required. Any valid `String` or `Char` expression.</param>
  /// <returns>A string or character converted to lowercase.</returns>
  public static char LCase(char Value);

  /// <summary>Returns a string or character converted to lowercase.</summary>
  /// <param name="Value">Required. Any valid `String` or `Char` expression.</param>
  /// <returns>A string or character converted to lowercase.</returns>
  public static string LCase(string Value);

  /// <summary>Returns a string containing a specified number of characters from the left side of a string.</summary>
  /// <param name="str">Required. `String` expression from which the leftmost characters are returned.</param>
  /// <param name="Length">Required. `Integer` expression. Numeric expression indicating how many characters to return. If 0, a zero-length string ("") is returned. If greater than or equal to the number of characters in `str`, the entire string is returned.</param>
  /// <exception cref="T:System.ArgumentException">`Length` &lt; 0.</exception>
  /// <returns>A string containing a specified number of characters from the left side of a string.</returns>
  public static string Left(string str, int Length);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(bool Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(byte Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(char Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(DateTime Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(decimal Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(double Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(short Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(int Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(long Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(object Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(sbyte Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(float Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(string Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(ushort Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(uint Expression);

  /// <summary>Returns an integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</summary>
  /// <param name="Expression">Any valid `String` expression or variable name. If `Expression` is of type `Object`, the `Len` function returns the size as it will be written to the file by the `FilePut` function.</param>
  /// <returns>An integer containing either the number of characters in a string or the nominal number of bytes required to store a variable.</returns>
  public static int Len(ulong Expression);

  /// <summary>Returns a left-aligned string containing the specified string adjusted to the specified length.</summary>
  /// <param name="Source">Required. `String` expression. Name of string variable.</param>
  /// <param name="Length">Required. `Integer` expression. Length of returned string.</param>
  /// <returns>A left-aligned string containing the specified string adjusted to the specified length.</returns>
  public static string LSet(string Source, int Length);

  /// <summary>Returns a string containing a copy of a specified string with no leading spaces (`LTrim`), no trailing spaces (`RTrim`), or no leading or trailing spaces (`Trim`).</summary>
  /// <param name="str">Required. Any valid `String` expression.</param>
  /// <returns>A string containing a copy of a specified string with no leading spaces (`LTrim`), no trailing spaces (`RTrim`), or no leading or trailing spaces (`Trim`).</returns>
  public static string LTrim(string str);

  /// <summary>Returns a string that contains all the characters starting from a specified position in a string.</summary>
  /// <param name="str">Required. `String` expression from which characters are returned.</param>
  /// <param name="Start">Required. `Integer` expression. Starting position of the characters to return. If `Start` is greater than the number of characters in `str`, the `Mid` function returns a zero-length string (""). `Start` is one-based.</param>
  /// <exception cref="T:System.ArgumentException">`Start` &lt;= 0 or `Length` &lt; 0.</exception>
  /// <returns>A string that consists of all the characters starting from the specified position in the string.</returns>
  public static string Mid(string str, int Start);

  /// <summary>Returns a string that contains a specified number of characters starting from a specified position in a string.</summary>
  /// <param name="str">Required. `String` expression from which characters are returned.</param>
  /// <param name="Start">Required. `Integer` expression. Starting position of the characters to return. If `Start` is greater than the number of characters in `str`, the `Mid` function returns a zero-length string (""). `Start` is one based.</param>
  /// <param name="Length">Optional. `Integer` expression. Number of characters to return. If omitted or if there are fewer than `Length` characters in the text (including the character at position `Start`), all characters from the start position to the end of the string are returned.</param>
  /// <exception cref="T:System.ArgumentException">`Start` &lt;= 0 or `Length` &lt; 0.</exception>
  /// <returns>A string that consists of the specified number of characters starting from the specified position in the string.</returns>
  public static string Mid(string str, int Start, int Length);

  /// <summary>Returns a string in which a specified substring has been replaced with another substring a specified number of times.</summary>
  /// <param name="Expression">Required. String expression containing substring to replace.</param>
  /// <param name="Find">Required. Substring being searched for.</param>
  /// <param name="Replacement">Required. Replacement substring.</param>
  /// <param name="Start">Optional. Position within `Expression` that starts a substring used for replacement. The return value of `Replace` is a string that begins at `Start`, with appropriate substitutions. If omitted, 1 is assumed.</param>
  /// <param name="Count">Optional. Number of substring substitutions to perform. If omitted, the default value is -1, which means "make all possible substitutions."</param>
  /// <param name="Compare">Optional. Numeric value indicating the kind of comparison to use when evaluating substrings. See Settings for values.</param>
  /// <exception cref="T:System.ArgumentException">`Count` &lt; -1 or `Start` &lt;= 0.</exception>
  /// <returns>One of the following values. ```If``Replace returns`````Find` is zero-length or `Nothing``` Copy of `Expression``````Replace` is zero-length`` Copy of `Expression` with no occurrences of `Find``````Expression` is zero-length or `Nothing`, or `Start` is greater than length of `Expression````Nothing``````Count` is 0`` Copy of `Expression````</returns>
  public static string Replace(string Expression, string Find, string Replacement, int Start = 1, int Count = -1, CompareMethod Compare = 0);

  /// <summary>Returns a string containing a specified number of characters from the right side of a string.</summary>
  /// <param name="str">Required. `String` expression from which the rightmost characters are returned.</param>
  /// <param name="Length">Required. `Integer`. Numeric expression indicating how many characters to return. If 0, a zero-length string ("") is returned. If greater than or equal to the number of characters in `str`, the entire string is returned.</param>
  /// <exception cref="T:System.ArgumentException">`Length` &lt; 0.</exception>
  /// <returns>A string containing a specified number of characters from the right side of a string.</returns>
  public static string Right(string str, int Length);

  /// <summary>Returns a right-aligned string containing the specified string adjusted to the specified length.</summary>
  /// <param name="Source">Required. `String` expression. Name of string variable.</param>
  /// <param name="Length">Required. `Integer` expression. Length of returned string.</param>
  /// <returns>A right-aligned string containing the specified string adjusted to the specified length.</returns>
  public static string RSet(string Source, int Length);

  /// <summary>Returns a string containing a copy of a specified string with no leading spaces (`LTrim`), no trailing spaces (`RTrim`), or no leading or trailing spaces (`Trim`).</summary>
  /// <param name="str">Required. Any valid `String` expression.</param>
  /// <returns>A string containing a copy of a specified string with no leading spaces (`LTrim`), no trailing spaces (`RTrim`), or no leading or trailing spaces (`Trim`).</returns>
  public static string RTrim(string str);

  /// <summary>Returns a string consisting of the specified number of spaces.</summary>
  /// <param name="Number">Required. `Integer` expression. The number of spaces you want in the string.</param>
  /// <exception cref="T:System.ArgumentException">`Number` &lt; 0.</exception>
  /// <returns>A string consisting of the specified number of spaces.</returns>
  public static string Space(int Number);

  /// <summary>Returns a zero-based, one-dimensional array containing a specified number of substrings.</summary>
  /// <param name="Expression">Required. `String` expression containing substrings and delimiters.</param>
  /// <param name="Delimiter">Optional. Any single character used to identify substring limits. If `Delimiter` is omitted, the space character (" ") is assumed to be the delimiter.</param>
  /// <param name="Limit">Optional. Maximum number of substrings into which the input string should be split. The default, -1, indicates that the input string should be split at every occurrence of the `Delimiter` string.</param>
  /// <param name="Compare">Optional. Numeric value indicating the comparison to use when evaluating substrings. See "Settings" for values.</param>
  /// <returns>`String` array. If `Expression` is a zero-length string (""), `Split` returns a single-element array containing a zero-length string. If `Delimiter` is a zero-length string, or if it does not appear anywhere in `Expression`, `Split` returns a single-element array containing the entire `Expression` string.</returns>
  public static string[] Split(string Expression, string Delimiter = " ", int Limit = -1, CompareMethod Compare = 0);

  /// <summary>Returns -1, 0, or 1, based on the result of a string comparison.</summary>
  /// <param name="String1">Required. Any valid `String` expression.</param>
  /// <param name="String2">Required. Any valid `String` expression.</param>
  /// <param name="Compare">Optional. Specifies the type of string comparison. If `Compare` is omitted, the `Option Compare` setting determines the type of comparison.</param>
  /// <exception cref="T:System.ArgumentException">`Compare` value is not valid.</exception>
  /// <returns>One of the following values: ```If``StrComp returns`````String1` sorts ahead of `String2```-1`````String1` is equal to `String2```0`````String1` sorts after `String2```1```</returns>
  public static int StrComp(string String1, string String2, CompareMethod Compare = 0);

  /// <summary>Returns a string converted as specified.</summary>
  /// <param name="str">Required. `String` expression to be converted.</param>
  /// <param name="Conversion">Required. `Microsoft.VisualBasic.VbStrConv` member. The enumeration value specifying the type of conversion to perform.</param>
  /// <param name="LocaleID">Optional. The `LocaleID` value, if different from the system `LocaleID` value. (The system `LocaleID` value is the default.)</param>
  /// <exception cref="T:System.ArgumentException">Unsupported `LocaleID`, `Conversion` &lt; 0 or &gt; 2048, or unsupported conversion for specified locale.</exception>
  /// <returns>A string converted as specified.</returns>
  public static string StrConv(string str, VbStrConv Conversion, int LocaleID = 0);

  /// <summary>Returns a string or object consisting of the specified character repeated the specified number of times.</summary>
  /// <param name="Number">Required. `Integer` expression. The length to the string to be returned.</param>
  /// <param name="Character">Required. Any valid `Char`, `String`, or `Object` expression. Only the first character of the expression will be used. If Character is of type `Object`, it must contain either a `Char` or a `String` value.</param>
  /// <exception cref="T:System.ArgumentException">`Number` is less than 0 or `Character` type is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`Character` is `Nothing`.</exception>
  /// <returns>A string or object consisting of the specified character repeated the specified number of times.</returns>
  public static string StrDup(int Number, char Character);

  /// <summary>Returns a string or object consisting of the specified character repeated the specified number of times.</summary>
  /// <param name="Number">Required. `Integer` expression. The length to the string to be returned.</param>
  /// <param name="Character">Required. Any valid `Char`, `String`, or `Object` expression. Only the first character of the expression will be used. If Character is of type `Object`, it must contain either a `Char` or a `String` value.</param>
  /// <exception cref="T:System.ArgumentException">`Number` is less than 0 or `Character` type is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`Character` is `Nothing`.</exception>
  /// <returns>A string or object consisting of the specified character repeated the specified number of times.</returns>
  public static object StrDup(int Number, object Character);

  /// <summary>Returns a string or object consisting of the specified character repeated the specified number of times.</summary>
  /// <param name="Number">Required. `Integer` expression. The length to the string to be returned.</param>
  /// <param name="Character">Required. Any valid `Char`, `String`, or `Object` expression. Only the first character of the expression will be used. If Character is of type `Object`, it must contain either a `Char` or a `String` value.</param>
  /// <exception cref="T:System.ArgumentException">`Number` is less than 0 or `Character` type is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`Character` is `Nothing`.</exception>
  /// <returns>A string or object consisting of the specified character repeated the specified number of times.</returns>
  public static string StrDup(int Number, string Character);

  /// <summary>Returns a string in which the order of the text elements in the specified string is reversed.</summary>
  /// <param name="Expression">Required. String expression whose text elements are to be reversed. If `Expression` is a zero-length string (""), a zero-length string is returned.</param>
  /// <returns>A string in which the order of the text elements in the specified string is reversed.</returns>
  public static string StrReverse(string Expression);

  /// <summary>Returns a string containing a copy of a specified string with no leading spaces (`LTrim`), no trailing spaces (`RTrim`), or no leading or trailing spaces (`Trim`).</summary>
  /// <param name="str">Required. Any valid `String` expression.</param>
  /// <returns>A string containing a copy of a specified string with no leading spaces (`LTrim`), no trailing spaces (`RTrim`), or no leading or trailing spaces (`Trim`).</returns>
  public static string Trim(string str);

  /// <summary>Returns a string or character containing the specified string converted to uppercase.</summary>
  /// <param name="Value">Required. Any valid `String` or `Char` expression.</param>
  /// <returns>A string or character containing the specified string converted to uppercase.</returns>
  public static char UCase(char Value);

  /// <summary>Returns a string or character containing the specified string converted to uppercase.</summary>
  /// <param name="Value">Required. Any valid `String` or `Char` expression.</param>
  /// <returns>A string or character containing the specified string converted to uppercase.</returns>
  public static string UCase(string Value);
}
