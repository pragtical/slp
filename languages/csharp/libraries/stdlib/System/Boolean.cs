/// <summary>Represents a Boolean (`true` or `false`) value.</summary>
public struct Boolean {

  /// <summary>Represents the Boolean value `false` as a string. This field is read-only.</summary>
  public static string FalseString;

  /// <summary>Represents the Boolean value `true` as a string. This field is read-only.</summary>
  public static string TrueString;

  /// <summary>Compares this instance to a specified `System.Boolean` object and returns an integer that indicates their relationship to one another.</summary>
  /// <param name="value">A `System.Boolean` object to compare to this instance.</param>
  /// <returns>A signed integer that indicates the relative values of this instance and `value`. ``` Return Value`` Condition```` Less than zero`` This instance is `false` and `value` is `true`.```` Zero`` This instance and `value` are equal (either both are `true` or both are `false`).```` Greater than zero`` This instance is `true` and `value` is `false`.```</returns>
  public int CompareTo(bool value);

  /// <summary>Compares this instance to a specified object and returns an integer that indicates their relationship to one another.</summary>
  /// <param name="obj">An object to compare to this instance, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`obj` is not a `System.Boolean`.</exception>
  /// <returns>A signed integer that indicates the relative order of this instance and `obj`. ``` Return Value`` Condition```` Less than zero`` This instance is `false` and `obj` is `true`.```` Zero`` This instance and `obj` are equal (either both are `true` or both are `false`).```` Greater than zero`` This instance is `true` and `obj` is `false`. -or- `obj` is `null`.```</returns>
  public int CompareTo(object obj);

  /// <summary>Returns a value indicating whether this instance is equal to a specified `System.Boolean` object.</summary>
  /// <param name="obj">A `System.Boolean` value to compare to this instance.</param>
  /// <returns>`true` if `obj` has the same value as this instance; otherwise, `false`.</returns>
  public bool Equals(bool obj);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare to this instance.</param>
  /// <returns>`true` if `obj` is a `System.Boolean` and has the same value as this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.Boolean`.</returns>
  public int GetHashCode();

  /// <summary>Returns the type code for the `System.Boolean` value type.</summary>
  /// <returns>The enumerated constant `System.TypeCode.Boolean`.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Converts the specified span representation of a logical value to its `System.Boolean` equivalent.</summary>
  /// <param name="value">A span containing the characters representing the value to convert.</param>
  /// <returns>`true` if `value` is equivalent to `System.Boolean.TrueString`; `false` if `value` is equivalent to `System.Boolean.FalseString`.</returns>
  public static bool Parse(ReadOnlySpan<char> value);

  /// <summary>Converts the specified string representation of a logical value to its `System.Boolean` equivalent.</summary>
  /// <param name="value">A string containing the value to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`value` is not equivalent to `System.Boolean.TrueString` or `System.Boolean.FalseString`.</exception>
  /// <returns>`true` if `value` is equivalent to `System.Boolean.TrueString`; `false` if `value` is equivalent to `System.Boolean.FalseString`.</returns>
  public static bool Parse(string value);

  /// <summary>Converts the value of this instance to its equivalent string representation (either "True" or "False").</summary>
  /// <returns>"True" (the value of the `System.Boolean.TrueString` property) if the value of this instance is `true`, or "False" (the value of the `System.Boolean.FalseString` property) if the value of this instance is `false`.</returns>
  public string ToString();

  /// <summary>Converts the value of this instance to its equivalent string representation (either "True" or "False").</summary>
  /// <param name="provider">(Reserved) An `System.IFormatProvider` object.</param>
  /// <returns>`System.Boolean.TrueString` if the value of this instance is `true`, or `System.Boolean.FalseString` if the value of this instance is `false`.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Tries to format the value of the current boolean instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten);

  /// <summary>Tries to convert the specified span representation of a logical value to its `System.Boolean` equivalent.</summary>
  /// <param name="value">A span containing the characters representing the value to convert.</param>
  /// <param name="result">When this method returns, if the conversion succeeded, contains `true` if `value` is equal to `System.Boolean.TrueString` or `false` if `value` is equal to `System.Boolean.FalseString`. If the conversion failed, contains `false`. The conversion fails if `value` is `null` or is not equal to the value of either the `System.Boolean.TrueString` or `System.Boolean.FalseString` field.</param>
  /// <returns>`true` if `value` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> value, out bool result);

  /// <summary>Tries to convert the specified string representation of a logical value to its `System.Boolean` equivalent.</summary>
  /// <param name="value">A string containing the value to convert.</param>
  /// <param name="result">When this method returns, if the conversion succeeded, contains `true` if `value` is equal to `System.Boolean.TrueString` or `false` if `value` is equal to `System.Boolean.FalseString`. If the conversion failed, contains `false`. The conversion fails if `value` is `null` or is not equal to the value of either the `System.Boolean.TrueString` or `System.Boolean.FalseString` field.</param>
  /// <returns>`true` if `value` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string value, out bool result);
}
