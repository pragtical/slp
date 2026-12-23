using System.Globalization;

/// <summary>Represents the Taiwan lunisolar calendar. As for the Taiwan calendar, years are calculated using the Gregorian calendar, while days and months are calculated using the lunisolar calendar.</summary>
public class TaiwanLunisolarCalendar : EastAsianLunisolarCalendar {

  /// <summary>Gets the eras that are relevant to the current `System.Globalization.TaiwanLunisolarCalendar` object.</summary>
  /// <returns>An array that consists of a single element having a value that is always the current era.</returns>
  public int[] Eras { get; }

  /// <summary>Gets the maximum date and time supported by the `System.Globalization.TaiwanLunisolarCalendar` class.</summary>
  /// <returns>The latest date and time supported by the `System.Globalization.TaiwanLunisolarCalendar` class, which is equivalent to the last moment of February 10, 2051 C.E. in the Gregorian calendar.</returns>
  public DateTime MaxSupportedDateTime { get; }

  /// <summary>Gets the minimum date and time supported by the `System.Globalization.TaiwanLunisolarCalendar` class.</summary>
  /// <returns>The earliest date and time supported by the `System.Globalization.TaiwanLunisolarCalendar` class, which is equivalent to the first moment of February 18, 1912 C.E. in the Gregorian calendar.</returns>
  public DateTime MinSupportedDateTime { get; }

  /// <summary>Initializes a new instance of the `System.Globalization.TaiwanLunisolarCalendar` class.</summary>
  public TaiwanLunisolarCalendar();

  /// <summary>Retrieves the era that corresponds to the specified `System.DateTime`.</summary>
  /// <param name="time">The `System.DateTime` to read.</param>
  /// <returns>An integer that represents the era specified in the `time` parameter.</returns>
  public int GetEra(DateTime time);
}
