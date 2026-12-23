using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class has been deprecated as of Visual Basic 2005.</summary>
public class CharArrayType {

  /// <summary>Returns a `CharArray` value that corresponds to the specified object.</summary>
  /// <param name="Value">Required. Object to convert to a `CharArray` value.</param>
  /// <returns>The `CharArray` value that corresponds to `Value`.</returns>
  public static char[] FromObject(object Value);

  /// <summary>Returns a `CharArray` value that corresponds to the specified string.</summary>
  /// <param name="Value">Required. String to convert to a `CharArray` value.</param>
  /// <returns>The `CharArray` value that corresponds to `Value`.</returns>
  public static char[] FromString(string Value);
}
