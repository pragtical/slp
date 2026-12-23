using System;

/// <summary>Represents a time zone.</summary>
public class TimeZone {

  /// <summary>Gets the time zone of the current computer.</summary>
  /// <returns>A `System.TimeZone` object that represents the current local time zone.</returns>
  public static TimeZone CurrentTimeZone { get; }

  /// <summary>Gets the daylight saving time zone name.</summary>
  /// <returns>The daylight saving time zone name.</returns>
  public string DaylightName { get; }

  /// <summary>Gets the standard time zone name.</summary>
  /// <exception cref="T:System.ArgumentNullException">An attempt was made to set this property to `null`.</exception>
  /// <returns>The standard time zone name.</returns>
  public string StandardName { get; }

  /// <summary>Returns the daylight saving time period for a particular year.</summary>
  /// <param name="year">The year that the daylight saving time period applies to.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`year` is less than 1 or greater than 9999.</exception>
  /// <returns>A `System.Globalization.DaylightTime` object that contains the start and end date for daylight saving time in `year`.</returns>
  public DaylightTime GetDaylightChanges(int year);

  /// <summary>Returns the Coordinated Universal Time (UTC) offset for the specified local time.</summary>
  /// <param name="time">A date and time value.</param>
  /// <returns>The Coordinated Universal Time (UTC) offset from `time`.</returns>
  public TimeSpan GetUtcOffset(DateTime time);

  /// <summary>Returns a value indicating whether the specified date and time is within a daylight saving time period.</summary>
  /// <param name="time">A date and time.</param>
  /// <returns>`true` if `time` is in a daylight saving time period; otherwise, `false`.</returns>
  public bool IsDaylightSavingTime(DateTime time);

  /// <summary>Returns a value indicating whether the specified date and time is within the specified daylight saving time period.</summary>
  /// <param name="time">A date and time.</param>
  /// <param name="daylightTimes">A daylight saving time period.</param>
  /// <exception cref="T:System.ArgumentNullException">`daylightTimes` is `null`.</exception>
  /// <returns>`true` if `time` is in `daylightTimes`; otherwise, `false`.</returns>
  public static bool IsDaylightSavingTime(DateTime time, DaylightTime daylightTimes);

  /// <summary>Returns the local time that corresponds to a specified date and time value.</summary>
  /// <param name="time">A Coordinated Universal Time (UTC) time.</param>
  /// <returns>A `System.DateTime` object whose value is the local time that corresponds to `time`.</returns>
  public DateTime ToLocalTime(DateTime time);

  /// <summary>Returns the Coordinated Universal Time (UTC) that corresponds to a specified time.</summary>
  /// <param name="time">A date and time.</param>
  /// <returns>A `System.DateTime` object whose value is the Coordinated Universal Time (UTC) that corresponds to `time`.</returns>
  public DateTime ToUniversalTime(DateTime time);
}
