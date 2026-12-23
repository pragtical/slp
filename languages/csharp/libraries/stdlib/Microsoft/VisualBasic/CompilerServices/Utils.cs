using Microsoft.VisualBasic.CompilerServices;

/// <summary>Contains utilities that the Visual Basic compiler uses.</summary>
public class Utils {

  /// <summary>Used by the Visual Basic compiler as a helper for `Redim`.</summary>
  /// <param name="arySrc">The array to be copied.</param>
  /// <param name="aryDest">The destination array.</param>
  /// <returns>The copied array.</returns>
  public static Array CopyArray(Array arySrc, Array aryDest);

  /// <summary>Retrieves and formats a localized resource string or error message.</summary>
  /// <param name="ResourceKey">The identifier of the string or error message to retrieve.</param>
  /// <param name="Args">An array of parameters to replace placeholders in the string or error message.</param>
  /// <returns>A formatted resource string or error message.</returns>
  public static string GetResourceString(string ResourceKey, params string[] Args);
}
