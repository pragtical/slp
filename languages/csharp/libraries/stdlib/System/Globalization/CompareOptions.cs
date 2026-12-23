using System.Globalization;

/// <summary>Defines the string comparison options to use with `System.Globalization.CompareInfo`.</summary>
public enum CompareOptions {

  /// <summary>Indicates the default option settings for string comparisons.</summary>
  None,

  /// <summary>Indicates that the string comparison ignores case differences.</summary>
  IgnoreCase,

  /// <summary>Indicates that the string comparison ignores nonspacing combining characters, such as diacritics. Nonspacing characters modify base characters without occupying their own space. The Unicode Standard defines combining characters as characters that are combined with base characters to produce a new character.</summary>
  IgnoreNonSpace,

  /// <summary>Indicates that the string comparison ignores symbols, including whitespace, punctuation, currency symbols, the percent sign, mathematical symbols, the ampersand, and similar characters.</summary>
  IgnoreSymbols,

  /// <summary>Indicates that the string comparison ignores the kana type. Kana type refers to Japanese hiragana and katakana characters, which represent phonetic sounds. Hiragana is used for native Japanese words, while katakana is used for words borrowed from other languages. With this option, hiragana and katakana characters that represent the same sound are considered equal.</summary>
  IgnoreKanaType,

  /// <summary>Indicates that the string comparison ignores character width. For example, full-width and half-width forms of Japanese katakana characters are considered equal with this option.</summary>
  IgnoreWidth,

  /// <summary>The option that specifies that string comparisons sort sequences of digits (Unicode general category "Nd") based on their numeric value. For example, "2" comes before "10". Non-digit characters such as decimal points, minus, and plus signs are not considered as part of the sequence and will terminate it. This flag is not valid for indexing methods (such as `System.Globalization.CompareInfo.IndexOf(System.String,System.String,System.Globalization.CompareOptions)` and `System.Globalization.CompareInfo.IsPrefix(System.String,System.String,System.Globalization.CompareOptions)`).</summary>
  NumericOrdering,

  /// <summary>Indicates that the string comparison ignores case and then performs an ordinal comparison. This is equivalent to converting both strings to uppercase using the invariant culture and then performing the comparison.</summary>
  OrdinalIgnoreCase,

  /// <summary>Indicates that the string comparison uses the string sort algorithm, where nonalphanumeric symbols (such as hyphens and apostrophes) are sorted before alphanumeric characters.</summary>
  StringSort,

  /// <summary>Indicates that the string comparison uses the Unicode UTF-16 encoded values of the strings, comparing them code unit by code unit. This results in a fast, culture-insensitive comparison where strings are ordered based only on their binary values. This option can't be combined with other `System.Globalization.CompareOptions` values and must be used alone.</summary>
  Ordinal,
}
