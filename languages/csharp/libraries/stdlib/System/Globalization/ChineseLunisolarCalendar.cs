using System.Globalization;

/// <summary>Represents time in divisions, such as months, days, and years. Years are calculated using the Chinese calendar, while days and months are calculated using the lunisolar calendar.</summary>
public class ChineseLunisolarCalendar : EastAsianLunisolarCalendar {

  /// <summary>Specifies the era that corresponds to the current `System.Globalization.ChineseLunisolarCalendar` object.</summary>
  public const int ChineseEra;

  /// <summary>Gets the eras that correspond to the range of dates and times supported by the current `System.Globalization.ChineseLunisolarCalendar` object.</summary>
  /// <returns>An array of 32-bit signed integers that specify the relevant eras. The return value for a `System.Globalization.ChineseLunisolarCalendar` object is always an array containing one element equal to the `System.Globalization.ChineseLunisolarCalendar.ChineseEra` value.</returns>
  public int[] Eras { get; }

  /// <summary>Gets the maximum date and time supported by the `System.Globalization.ChineseLunisolarCalendar` class.</summary>
  /// <returns>A `System.DateTime` type that represents the last moment on January 28, 2101 in the Gregorian calendar, which is approximately equal to the constructor `DateTime(2101, 1, 28, 23, 59, 59, 999)`.</returns>
  public DateTime MaxSupportedDateTime { get; }

  /// <summary>Gets the minimum date and time supported by the `System.Globalization.ChineseLunisolarCalendar` class.</summary>
  /// <returns>A `System.DateTime` type that represents February 19, 1901 in the Gregorian calendar, which is equivalent to the constructor, `DateTime(1901, 2, 19)`.</returns>
  public DateTime MinSupportedDateTime { get; }

  /// <summary>Initializes a new instance of the `System.Globalization.ChineseLunisolarCalendar` class.</summary>
  public ChineseLunisolarCalendar();

  /// <summary>Retrieves the era that corresponds to the specified `System.DateTime` type.</summary>
  /// <param name="time">The `System.DateTime` type to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` is less than `System.Globalization.ChineseLunisolarCalendar.MinSupportedDateTime` or greater than `System.Globalization.ChineseLunisolarCalendar.MaxSupportedDateTime`.</exception>
  /// <returns>An integer that represents the era in the `time` parameter.</returns>
  public int GetEra(DateTime time);
}
