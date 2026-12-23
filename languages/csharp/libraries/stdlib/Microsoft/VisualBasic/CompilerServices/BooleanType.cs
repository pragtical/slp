using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class has been deprecated as of Visual Basic 2005.</summary>
public class BooleanType {

  /// <summary>Returns a `Boolean` value that corresponds to the specified object.</summary>
  /// <param name="Value">Required. Object to convert to a `Boolean` value.</param>
  /// <returns>The `Boolean` value that corresponds to `Value`.</returns>
  public static bool FromObject(object Value);

  /// <summary>Returns a `Boolean` value that corresponds to the specified string.</summary>
  /// <param name="Value">Required. String to convert to a `Boolean` value.</param>
  /// <returns>The `Boolean` value that corresponds to `Value`.</returns>
  public static bool FromString(string Value);
}
