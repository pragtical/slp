using System.Data.SqlTypes;

/// <summary>Specifies the compare option values for a `System.Data.SqlTypes.SqlString` structure.</summary>
public enum SqlCompareOptions {

  /// <summary>Specifies the default option settings for `System.Data.SqlTypes.SqlString` comparisons.</summary>
  None,

  /// <summary>Specifies that `System.Data.SqlTypes.SqlString` comparisons must ignore case.</summary>
  IgnoreCase,

  /// <summary>Specifies that `System.Data.SqlTypes.SqlString` comparisons must ignore nonspace combining characters, such as diacritics. The Unicode Standard defines combining characters as characters that are combined with base characters to produce a new character. Non-space combining characters do not use character space by themselves when rendered. For more information about non-space combining characters, see the Unicode Standard at https://www.unicode.org.</summary>
  IgnoreNonSpace,

  /// <summary>Specifies that `System.Data.SqlTypes.SqlString` comparisons must ignore the Kana type. Kana type refers to Japanese hiragana and katakana characters that represent phonetic sounds in the Japanese language. Hiragana is used for native Japanese expressions and words, while katakana is used for words borrowed from other languages, such as "computer" or "Internet". A phonetic sound can be expressed in both hiragana and katakana. If this value is selected, the hiragana character for one sound is considered equal to the katakana character for the same sound.</summary>
  IgnoreKanaType,

  /// <summary>Specifies that `System.Data.SqlTypes.SqlString` comparisons must ignore the character width. For example, Japanese katakana characters can be written as full-width or half-width and, if this value is selected, the katakana characters written as full-width are considered equal to the same characters written in half-width.</summary>
  IgnoreWidth,

  /// <summary>Performs a binary sort.</summary>
  BinarySort2,

  /// <summary>Specifies that sorts should be based on a characters numeric value instead of its alphabetical value.</summary>
  BinarySort,
}
