using Microsoft.VisualBasic;

/// <summary>Indicates which type of conversion to perform when calling the `StrConv` function.</summary>
public enum VbStrConv {

  /// <summary>Performs no conversion.</summary>
  None,

  /// <summary>Converts the string to uppercase characters. This member is equivalent to the Visual Basic constant `vbUpperCase`.</summary>
  Uppercase,

  /// <summary>Converts the string to lowercase characters. This member is equivalent to the Visual Basic constant `vbLowerCase`.</summary>
  Lowercase,

  /// <summary>Converts the first letter of every word in the string to uppercase. This member is equivalent to the Visual Basic constant `vbProperCase`.</summary>
  ProperCase,

  /// <summary>Converts narrow (single-byte) characters in the string to wide (double-byte) characters. Applies to Asian locales. This member is equivalent to the Visual Basic constant `vbWide`. The conversion may use Normalization Form C even if an input character is already full-width. For example, the string "は゛" (which is already full-width) is normalized to "ば". See Unicode normalization forms.</summary>
  Wide,

  /// <summary>Converts wide (double-byte) characters in the string to narrow (single-byte) characters. Applies to Asian locales. This member is equivalent to the Visual Basic constant `vbNarrow`.</summary>
  Narrow,

  /// <summary>Converts Hiragana characters in the string to Katakana characters. Applies to Japanese locale only. This member is equivalent to the Visual Basic constant `vbKatakana`.</summary>
  Katakana,

  /// <summary>Converts Katakana characters in the string to Hiragana characters. Applies to Japanese locale only. This member is equivalent to the Visual Basic constant `vbHiragana`.</summary>
  Hiragana,

  /// <summary>Converts the string to Simplified Chinese characters. This member is equivalent to the Visual Basic constant `vbSimplifiedChinese`.</summary>
  SimplifiedChinese,

  /// <summary>Converts the string to Traditional Chinese characters. This member is equivalent to the Visual Basic constant `vbTraditionalChinese`.</summary>
  TraditionalChinese,

  /// <summary>Converts the string from file system rules for casing to linguistic rules. This member is equivalent to the Visual Basic constant `vbLinguisticCasing`.</summary>
  LinguisticCasing,
}
