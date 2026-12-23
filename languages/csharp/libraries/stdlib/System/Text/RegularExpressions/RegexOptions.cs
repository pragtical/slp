using System.Text.RegularExpressions;

/// <summary>Provides enumerated values to use to set regular expression options.</summary>
public enum RegexOptions {

  /// <summary>Specifies that no options are set. For more information about the default behavior of the regular expression engine, see the "Default Options" section in the ` Regular Expression Options` article.</summary>
  None,

  /// <summary>Specifies case-insensitive matching. For more information, see the "Case-Insensitive Matching" section in the ` Regular Expression Options` article.</summary>
  IgnoreCase,

  /// <summary>Multiline mode. Changes the meaning of `^` and `$` so they match at the beginning and end, respectively, of any line, and not just the beginning and end of the entire string. For more information, see the "Multiline Mode" section in the ` Regular Expression Options` article.</summary>
  Multiline,

  /// <summary>Specifies that the only valid captures are explicitly named or numbered groups of the form `(?&lt;name&gt;...)`. This allows unnamed parentheses to act as noncapturing groups without the syntactic clumsiness of the expression `(?:...)`. For more information, see the "Explicit Captures Only" section in the ` Regular Expression Options` article.</summary>
  ExplicitCapture,

  /// <summary>Specifies that the regular expression is compiled to MSIL code, instead of being interpreted. Compiled regular expressions maximize run-time performance at the expense of initialization time. For more information, see the "Compiled Regular Expressions" section in the ` Regular Expression Options` article.</summary>
  Compiled,

  /// <summary>Specifies single-line mode. Changes the meaning of the dot (`.`) so it matches every character (instead of every character except `\n`). For more information, see the "Single-line Mode" section in the ` Regular Expression Options` article.</summary>
  Singleline,

  /// <summary>Eliminates unescaped white space from the pattern and enables comments marked with `#`. However, this value does not affect or eliminate white space in ` character classes`, numeric ` quantifiers`, or tokens that mark the beginning of individual ` regular expression language elements`. For more information, see the "Ignore White Space" section of the ` Regular Expression Options` article.</summary>
  IgnorePatternWhitespace,

  /// <summary>Specifies that the search will be from right to left instead of from left to right. For more information, see the "Right-to-Left Mode" section in the ` Regular Expression Options` article.</summary>
  RightToLeft,

  /// <summary>Enables ECMAScript-compliant behavior for the expression. This value can be used only in conjunction with the `System.Text.RegularExpressions.RegexOptions.IgnoreCase`, `System.Text.RegularExpressions.RegexOptions.Multiline`, and `System.Text.RegularExpressions.RegexOptions.Compiled` values. The use of this value with any other values results in an exception.</summary>
  ECMAScript,

  /// <summary>Specifies that cultural differences in language are ignored. For more information, see the "Comparison Using the Invariant Culture" section in the ` Regular Expression Options` article.</summary>
  CultureInvariant,

  /// <summary>Enable matching using an approach that avoids backtracking and guarantees linear-time processing in the length of the input. For more information, see the "NonBacktracking mode" section in the ` Regular Expression Options` article.</summary>
  NonBacktracking,

  /// <summary>Make `^`, `$`, `\Z`, and `.` recognize all common newline sequences (`\r\n`, `\r`, `\n`, `\v` (VT), `\f` (FF), and the Unicode newlines `\u0085`, `\u2028`, `\u2029`) instead of only `\n`. For more information, see the ` Regular Expression Options` article.</summary>
  AnyNewLine,
}
