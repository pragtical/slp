using System.Runtime.CompilerServices;

/// <summary>Provides a static method to create a `System.FormattableString` object from a composite format string and its arguments.</summary>
public class FormattableStringFactory {

  /// <summary>Creates a `System.FormattableString` instance from a composite format string and its arguments.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arguments">The arguments whose string representations are to be inserted in the result string.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`. -or- `arguments` is `null`.</exception>
  /// <returns>The object that represents the composite format string and its arguments.</returns>
  public static FormattableString Create(string format, params object[] arguments);
}
