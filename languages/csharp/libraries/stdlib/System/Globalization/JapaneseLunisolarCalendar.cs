using System.Globalization;

/// <summary>Represents time in divisions, such as months, days, and years. Years are calculated as for the Japanese calendar, while days and months are calculated using the lunisolar calendar.</summary>
public class JapaneseLunisolarCalendar : EastAsianLunisolarCalendar {

  /// <summary>Specifies the current era.</summary>
  public const int JapaneseEra;

  /// <summary>Gets the eras that are relevant to the `System.Globalization.JapaneseLunisolarCalendar` object.</summary>
  /// <returns>An array of 32-bit signed integers that specify the relevant eras.</returns>
  public int[] Eras { get; }

  /// <summary>Gets the maximum date and time supported by the `System.Globalization.JapaneseLunisolarCalendar` class.</summary>
  /// <returns>The latest date and time supported by the `System.Globalization.JapaneseLunisolarCalendar` class, which is equivalent to the last moment of January 22, 2050 C.E. in the Gregorian calendar.</returns>
  public DateTime MaxSupportedDateTime { get; }

  /// <summary>Gets the minimum date and time supported by the `System.Globalization.JapaneseLunisolarCalendar` class.</summary>
  /// <returns>The earliest date and time supported by the `System.Globalization.JapaneseLunisolarCalendar` class, which is equivalent to the first moment of January 28, 1960 C.E. in the Gregorian calendar.</returns>
  public DateTime MinSupportedDateTime { get; }

  /// <summary>Initializes a new instance of the `System.Globalization.JapaneseLunisolarCalendar` class.</summary>
  public JapaneseLunisolarCalendar();

  /// <summary>Retrieves the era that corresponds to the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer that represents the era specified in the `time` parameter.</returns>
  public int GetEra(DateTime time);
}
