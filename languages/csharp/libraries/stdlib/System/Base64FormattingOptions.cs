using System;

/// <summary>Specifies whether relevant `erload:System.Convert.ToBase64CharArray` and `erload:System.Convert.ToBase64String` methods insert line breaks in their output.</summary>
public enum Base64FormattingOptions {

  /// <summary>Does not insert line breaks after every 76 characters in the string representation.</summary>
  None,

  /// <summary>Inserts line breaks after every 76 characters in the string representation.</summary>
  InsertLineBreaks,
}
