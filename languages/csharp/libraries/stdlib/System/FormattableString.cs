using System;

/// <summary>Represents a composite format string, along with the arguments to be formatted.</summary>
public class FormattableString {

  /// <summary>Gets the number of arguments to be formatted.</summary>
  /// <returns>The number of arguments to be formatted.</returns>
  public int ArgumentCount { get; }

  /// <summary>Returns the composite format string.</summary>
  /// <returns>The composite format string.</returns>
  public string Format { get; }

  /// <summary>Returns a result string in which arguments are formatted by using the conventions of the current culture.</summary>
  /// <param name="formattable">The string to be formatted.</param>
  /// <returns>The string that results from formatting the current instance by using the conventions of the current culture.</returns>
  public static string CurrentCulture(FormattableString formattable);

  /// <summary>Returns the argument at the specified index position.</summary>
  /// <param name="index">The index of the argument. Its value can range from zero to one less than the value of `System.FormattableString.ArgumentCount`.</param>
  /// <returns>The argument.</returns>
  public object GetArgument(int index);

  /// <summary>Returns an object array that contains one or more objects to format.</summary>
  /// <returns>An object array that contains one or more objects to format.</returns>
  public object[] GetArguments();

  /// <summary>Returns a result string in which arguments are formatted by using the conventions of the invariant culture.</summary>
  /// <param name="formattable">The object to convert to a result string.</param>
  /// <exception cref="T:System.ArgumentNullException">`formattable` is `null`.</exception>
  /// <returns>The string that results from formatting the current instance by using the conventions of the invariant culture.</returns>
  public static string Invariant(FormattableString formattable);

  /// <summary>Returns the string that results from formatting the composite format string along with its arguments by using the formatting conventions of the current culture.</summary>
  /// <returns>A result string formatted by using the conventions of the current culture.</returns>
  public string ToString();

  /// <summary>Returns the string that results from formatting the composite format string along with its arguments by using the formatting conventions of a specified culture.</summary>
  /// <param name="formatProvider">An object that provides culture-specific formatting information.</param>
  /// <returns>A result string formatted by using the conventions of `formatProvider`.</returns>
  public string ToString(IFormatProvider formatProvider);
}
