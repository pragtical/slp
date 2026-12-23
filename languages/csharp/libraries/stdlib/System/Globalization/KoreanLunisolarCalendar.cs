using System.Globalization;

/// <summary>Represents time in divisions, such as months, days, and years. Years are calculated using the Gregorian calendar, while days and months are calculated using the lunisolar calendar.</summary>
public class KoreanLunisolarCalendar : EastAsianLunisolarCalendar {

  /// <summary>Specifies the Gregorian era that corresponds to the current `System.Globalization.KoreanLunisolarCalendar` object.</summary>
  public const int GregorianEra;

  /// <summary>Gets the eras that correspond to the range of dates and times supported by the current `System.Globalization.KoreanLunisolarCalendar` object.</summary>
  /// <returns>An array of 32-bit signed integers that specify the relevant eras. The return value for a `System.Globalization.KoreanLunisolarCalendar` object is always an array containing one element equal to the `System.Globalization.KoreanLunisolarCalendar.GregorianEra` value.</returns>
  public int[] Eras { get; }

  /// <summary>Gets the maximum date and time supported by the `System.Globalization.KoreanLunisolarCalendar` class.</summary>
  /// <returns>The latest date and time supported by the `System.Globalization.KoreanLunisolarCalendar` class, which is equivalent to the last moment of February 10, 2051 C.E. in the Gregorian calendar.</returns>
  public DateTime MaxSupportedDateTime { get; }

  /// <summary>Gets the minimum date and time supported by the `System.Globalization.KoreanLunisolarCalendar` class.</summary>
  /// <returns>The earliest date and time supported by the `System.Globalization.KoreanLunisolarCalendar` class.</returns>
  public DateTime MinSupportedDateTime { get; }

  /// <summary>Initializes a new instance of the `System.Globalization.KoreanLunisolarCalendar` class.</summary>
  public KoreanLunisolarCalendar();

  /// <summary>Retrieves the era that corresponds to the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`time` represents a date and time less than `System.Globalization.KoreanLunisolarCalendar.MinSupportedDateTime` or greater than `System.Globalization.KoreanLunisolarCalendar.MaxSupportedDateTime`.</exception>
  /// <returns>An integer that represents the era specified by the `time` parameter. The return value for a `System.Globalization.KoreanLunisolarCalendar` object is always the `System.Globalization.KoreanLunisolarCalendar.GregorianEra` value.</returns>
  public int GetEra(DateTime time);
}
