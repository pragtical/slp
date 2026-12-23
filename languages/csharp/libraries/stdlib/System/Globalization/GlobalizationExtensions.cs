using System.Globalization;

/// <summary>Provides globalization-related extension methods.</summary>
public class GlobalizationExtensions {

  /// <summary>Returns a `System.StringComparer` object based on the culture-sensitive string comparison rules of a specified `System.Globalization.CompareInfo` object.</summary>
  /// <param name="compareInfo">An object that supports culture-sensitive string comparison.</param>
  /// <param name="options">A value that defines how strings should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, the enumeration value `System.Globalization.CompareOptions.OrdinalIgnoreCase`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, `System.Globalization.CompareOptions.IgnoreKanaType`, and `System.Globalization.CompareOptions.StringSort`.</param>
  /// <exception cref="T:System.ArgumentNullException">`compareInfo` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` is invalid.</exception>
  /// <returns>An object that can be used to perform string comparisons.</returns>
  public static StringComparer GetStringComparer(CompareInfo compareInfo, CompareOptions options);
}
