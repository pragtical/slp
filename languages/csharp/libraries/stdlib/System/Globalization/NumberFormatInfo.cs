using System.Globalization;

/// <summary>Provides culture-specific information for formatting and parsing numeric values.</summary>
public class NumberFormatInfo {

  /// <summary>Gets or sets the number of decimal places to use in currency values.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a value that is less than 0 or greater than 99.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The number of decimal places to use in currency values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is 2.</returns>
  public int CurrencyDecimalDigits { get; set; }

  /// <summary>Gets or sets the string to use as the decimal separator in currency values.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <exception cref="T:System.ArgumentException">The property is being set to an empty string.</exception>
  /// <returns>The string to use as the decimal separator in currency values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is ".".</returns>
  public string CurrencyDecimalSeparator { get; set; }

  /// <summary>Gets or sets the string that separates groups of digits to the left of the decimal in currency values.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string that separates groups of digits to the left of the decimal in currency values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is ",".</returns>
  public string CurrencyGroupSeparator { get; set; }

  /// <summary>Gets or sets the number of digits in each group to the left of the decimal in currency values.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The property is being set and the array contains an entry that is less than 0 or greater than 9. -or- The property is being set and the array contains an entry, other than the last entry, that is set to 0.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The number of digits in each group to the left of the decimal in currency values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is a one-dimensional array with only one element, which is set to 3.</returns>
  public int[] CurrencyGroupSizes { get; set; }

  /// <summary>Gets or sets the format pattern for negative currency values.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is set to a value that's less than 0 or greater than 16. On .NET Core 3.1 and earlier versions, this exception is thrown if the value is greater than 15.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The format pattern for negative currency values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is 0, which represents "(\$n)", where "\$" is the `System.Globalization.NumberFormatInfo.CurrencySymbol` and "n" is a number.</returns>
  public int CurrencyNegativePattern { get; set; }

  /// <summary>Gets or sets the format pattern for positive currency values.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a value that is less than 0 or greater than 3.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The format pattern for positive currency values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is 0, which represents "\$n", where "\$" is the `System.Globalization.NumberFormatInfo.CurrencySymbol` and "n" is a number.</returns>
  public int CurrencyPositivePattern { get; set; }

  /// <summary>Gets or sets the string to use as the currency symbol.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string to use as the currency symbol. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is "¤".</returns>
  public string CurrencySymbol { get; set; }

  /// <summary>Gets a read-only `System.Globalization.NumberFormatInfo` that formats values based on the current culture.</summary>
  /// <returns>A read-only `System.Globalization.NumberFormatInfo` based on the culture of the current thread.</returns>
  public static NumberFormatInfo CurrentInfo { get; }

  /// <summary>Gets or sets a value that specifies how the graphical user interface displays the shape of a digit.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <exception cref="T:System.ArgumentException">The value in a set operation is not a valid `System.Globalization.DigitShapes` value.</exception>
  /// <returns>One of the enumeration values that specifies the culture-specific digit shape.</returns>
  public DigitShapes DigitSubstitution { get; set; }

  /// <summary>Gets a read-only `System.Globalization.NumberFormatInfo` object that is culture-independent (invariant).</summary>
  /// <returns>A read-only object that is culture-independent (invariant).</returns>
  public static NumberFormatInfo InvariantInfo { get; }

  /// <summary>Gets a value that indicates whether this `System.Globalization.NumberFormatInfo` object is read-only.</summary>
  /// <returns>`true` if the `System.Globalization.NumberFormatInfo` is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets or sets the string that represents the IEEE NaN (not a number) value.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string that represents the IEEE NaN (not a number) value. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is "NaN".</returns>
  public string NaNSymbol { get; set; }

  /// <summary>Gets or sets a string array of native digits equivalent to the Western digits 0 through 9.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <exception cref="T:System.ArgumentNullException">In a set operation, the value is `null`. -or- In a set operation, an element of the value array is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">In a set operation, the value array does not contain 10 elements. -or- In a set operation, an element of the value array does not contain either a single `System.Char` object or a pair of `System.Char` objects that comprise a surrogate pair. -or- In a set operation, an element of the value array is not a number digit as defined by the Unicode Standard. That is, the digit in the array element does not have the Unicode `Number, Decimal Digit` (Nd) General Category value. -or- In a set operation, the numeric value of an element in the value array does not correspond to the element's position in the array. That is, the element at index 0, which is the first element of the array, does not have a numeric value of 0, or the element at index 1 does not have a numeric value of 1.</exception>
  /// <returns>A string array that contains the native equivalent of the Western digits 0 through 9. The default is an array having the elements "0", "1", "2", "3", "4", "5", "6", "7", "8", and "9".</returns>
  public string[] NativeDigits { get; set; }

  /// <summary>Gets or sets the string that represents negative infinity.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string that represents negative infinity. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is "-Infinity".</returns>
  public string NegativeInfinitySymbol { get; set; }

  /// <summary>Gets or sets the string that denotes that the associated number is negative.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string that denotes that the associated number is negative. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is "-".</returns>
  public string NegativeSign { get; set; }

  /// <summary>Gets or sets the number of decimal places to use in numeric values.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a value that is less than 0 or greater than 99.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The number of decimal places to use in numeric values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is 2.</returns>
  public int NumberDecimalDigits { get; set; }

  /// <summary>Gets or sets the string to use as the decimal separator in numeric values.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <exception cref="T:System.ArgumentException">The property is being set to an empty string.</exception>
  /// <returns>The string to use as the decimal separator in numeric values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is ".".</returns>
  public string NumberDecimalSeparator { get; set; }

  /// <summary>Gets or sets the string that separates groups of digits to the left of the decimal in numeric values.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string that separates groups of digits to the left of the decimal in numeric values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is ",".</returns>
  public string NumberGroupSeparator { get; set; }

  /// <summary>Gets or sets the number of digits in each group to the left of the decimal in numeric values.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The property is being set and the array contains an entry that is less than 0 or greater than 9. -or- The property is being set and the array contains an entry, other than the last entry, that is set to 0.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The number of digits in each group to the left of the decimal in numeric values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is a one-dimensional array with only one element, which is set to 3.</returns>
  public int[] NumberGroupSizes { get; set; }

  /// <summary>Gets or sets the format pattern for negative numeric values.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a value that is less than 0 or greater than 4.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The format pattern for negative numeric values.</returns>
  public int NumberNegativePattern { get; set; }

  /// <summary>Gets or sets the number of decimal places to use in percent values.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a value that is less than 0 or greater than 99.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The number of decimal places to use in percent values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is 2.</returns>
  public int PercentDecimalDigits { get; set; }

  /// <summary>Gets or sets the string to use as the decimal separator in percent values.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <exception cref="T:System.ArgumentException">The property is being set to an empty string.</exception>
  /// <returns>The string to use as the decimal separator in percent values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is ".".</returns>
  public string PercentDecimalSeparator { get; set; }

  /// <summary>Gets or sets the string that separates groups of digits to the left of the decimal in percent values.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string that separates groups of digits to the left of the decimal in percent values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is ",".</returns>
  public string PercentGroupSeparator { get; set; }

  /// <summary>Gets or sets the number of digits in each group to the left of the decimal in percent values.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The property is being set and the array contains an entry that is less than 0 or greater than 9. -or- The property is being set and the array contains an entry, other than the last entry, that is set to 0.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The number of digits in each group to the left of the decimal in percent values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is a one-dimensional array with only one element, which is set to 3.</returns>
  public int[] PercentGroupSizes { get; set; }

  /// <summary>Gets or sets the format pattern for negative percent values.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a value that is less than 0 or greater than 11.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The format pattern for negative percent values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is 0, which represents "-n %", where "%" is the `System.Globalization.NumberFormatInfo.PercentSymbol` and "n" is a number.</returns>
  public int PercentNegativePattern { get; set; }

  /// <summary>Gets or sets the format pattern for positive percent values.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The property is being set to a value that is less than 0 or greater than 3.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The format pattern for positive percent values. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is 0, which represents "n %", where "%" is the `System.Globalization.NumberFormatInfo.PercentSymbol` and "n" is a number.</returns>
  public int PercentPositivePattern { get; set; }

  /// <summary>Gets or sets the string to use as the percent symbol.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string to use as the percent symbol. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is "%".</returns>
  public string PercentSymbol { get; set; }

  /// <summary>Gets or sets the string to use as the per mille symbol.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string to use as the per mille symbol. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is "‰", which is the Unicode character U+2030.</returns>
  public string PerMilleSymbol { get; set; }

  /// <summary>Gets or sets the string that represents positive infinity.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is being set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string that represents positive infinity. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is "Infinity".</returns>
  public string PositiveInfinitySymbol { get; set; }

  /// <summary>Gets or sets the string that denotes that the associated number is positive.</summary>
  /// <exception cref="T:System.ArgumentNullException">In a set operation, the value to be assigned is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The property is being set and the `System.Globalization.NumberFormatInfo` object is read-only.</exception>
  /// <returns>The string that denotes that the associated number is positive. The default for `System.Globalization.NumberFormatInfo.InvariantInfo` is "+".</returns>
  public string PositiveSign { get; set; }

  /// <summary>Initializes a new writable instance of the `System.Globalization.NumberFormatInfo` class that is culture-independent (invariant).</summary>
  public NumberFormatInfo();

  /// <summary>Creates a shallow copy of the `System.Globalization.NumberFormatInfo` object.</summary>
  /// <returns>A new object copied from the original `System.Globalization.NumberFormatInfo` object.</returns>
  public object Clone();

  /// <summary>Gets an object of the specified type that provides a number formatting service.</summary>
  /// <param name="formatType">The `System.Type` of the required formatting service.</param>
  /// <returns>The current `System.Globalization.NumberFormatInfo`, if `formatType` is the same as the type of the current `System.Globalization.NumberFormatInfo`; otherwise, `null`.</returns>
  public object GetFormat(Type formatType);

  /// <summary>Gets the `System.Globalization.NumberFormatInfo` associated with the specified `System.IFormatProvider`.</summary>
  /// <param name="formatProvider">The `System.IFormatProvider` used to get the `System.Globalization.NumberFormatInfo`. -or- `null` to get `System.Globalization.NumberFormatInfo.CurrentInfo`.</param>
  /// <returns>The `System.Globalization.NumberFormatInfo` associated with the specified `System.IFormatProvider`.</returns>
  public static NumberFormatInfo GetInstance(IFormatProvider formatProvider);

  /// <summary>Returns a read-only `System.Globalization.NumberFormatInfo` wrapper.</summary>
  /// <param name="nfi">The `System.Globalization.NumberFormatInfo` to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`nfi` is `null`.</exception>
  /// <returns>A read-only `System.Globalization.NumberFormatInfo` wrapper around `nfi`.</returns>
  public static NumberFormatInfo ReadOnly(NumberFormatInfo nfi);
}
