using Microsoft.VisualBasic.CompilerServices;

/// <summary>This class has been deprecated as of Visual Basic 2005.</summary>
public class IntegerType {

  /// <summary>Returns an `Integer` value that corresponds to the specified object.</summary>
  /// <param name="Value">Required. Object to convert to an `Integer` value.</param>
  /// <returns>The `Integer` value that corresponds to `Value`.</returns>
  public static int FromObject(object Value);

  /// <summary>Returns an `Integer` value that corresponds to the specified string.</summary>
  /// <param name="Value">Required. String to convert to an `Integer` value.</param>
  /// <returns>The `Integer` value that corresponds to `Value`.</returns>
  public static int FromString(string Value);
}
