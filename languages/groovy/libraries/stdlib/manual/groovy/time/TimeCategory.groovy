import groovy.time.TimeCategory;

/** Use `groovy.time.TimeCategory` to access these members. */
class TimeCategory {

  /** Alias for getDays(Integer). */
  static Duration getDay(Integer self);

  /** Gets the daylight savings offset for the supplied duration interpreted as a date. */
  static Duration getDaylightSavingsOffset(BaseDuration self);

  /** Get the DST offset (if any) for the default locale and the given date. */
  static Duration getDaylightSavingsOffset(Date self);

  /** Returns a day-based duration for the supplied number of days. */
  static Duration getDays(Integer self);

  /** Alias for getHours(Integer). */
  static TimeDuration getHour(Integer self);

  /** Returns an hour-based duration for the supplied number of hours. */
  static TimeDuration getHours(Integer self);

  /** Alias for getMilliseconds(Integer). */
  static TimeDuration getMillisecond(Integer self);

  /** Returns a millisecond-based duration for the supplied number of milliseconds. */
  static TimeDuration getMilliseconds(Integer self);

  /** Alias for getMinutes(Integer). */
  static TimeDuration getMinute(Integer self);

  /** Returns a minute-based duration for the supplied number of minutes. */
  static TimeDuration getMinutes(Integer self);

  /** Alias for getMonths(Integer). */
  static DatumDependentDuration getMonth(Integer self);

  /** Returns a month-based duration for the supplied number of months. */
  static DatumDependentDuration getMonths(Integer self);

  /** Return a Duration representing the DST difference (if any) between two dates. i.e. if one date is before the DST changeover, and the other date is after, the resulting duration will represent the DST offset. */
  static Duration getRelativeDaylightSavingsOffset(Date self, Date other);

  /** Alias for getSeconds(Integer). */
  static TimeDuration getSecond(Integer self);

  /** Returns a second-based duration for the supplied number of seconds. */
  static TimeDuration getSeconds(Integer self);

  /** Retrieves the default TimeZone for a date by using the default Locale settings. Recommended that you use TimeZone.getDefault() instead. */
  @Deprecatedpublic static TimeZone getTimeZone(Date self);

  /** Alias for getWeeks(Integer). */
  static Duration getWeek(Integer self);

  /** Returns a week-based duration for the supplied number of weeks. */
  static Duration getWeeks(Integer self);

  /** Alias for getYears(Integer). */
  static DatumDependentDuration getYear(Integer self);

  /** Returns a year-based duration for the supplied number of years. */
  static DatumDependentDuration getYears(Integer self);

  /** Subtracts a duration from a date. */
  static Date minus(Date date, BaseDuration duration);

  /** Subtract one date from the other. */
  static TimeDuration minus(Date lhs, Date rhs);

  /** Adds a duration to a date. */
  static Date plus(Date date, BaseDuration duration);

}
