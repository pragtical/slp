import java.time.chrono.Chronology;

/**
 * A calendar system, used to organize and identify dates.
 */
public interface Chronology extends Comparable {

  /**
   * Obtains an instance of `Chronology` from a temporal object.
   * @param temporal the temporal to convert, not null
   * @return the chronology, not null
   * @throws DateTimeException if unable to convert to a `Chronology`
   */
  public static Chronology from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `Chronology` from a locale.
   * @param locale the locale to use to obtain the calendar system, not null
   * @return the calendar system associated with the locale, not null
   * @throws DateTimeException if the locale-specified calendar cannot be found
   */
  public static Chronology ofLocale(Locale locale);

  /**
   * Obtains an instance of `Chronology` from a chronology ID or calendar system type.
   * @param id the chronology ID or calendar system type, not null
   * @return the chronology with the identifier requested, not null
   * @throws DateTimeException if the chronology cannot be found
   */
  public static Chronology of(String id);

  /**
   * Returns the available chronologies.
   * @return the independent, modifiable set of the available chronology IDs, not null
   */
  public static Set<Chronology> getAvailableChronologies();

  /**
   * Gets the ID of the chronology.
   * @return the chronology ID, not null
   */
  public String getId();

  /**
   * Gets the calendar type of the calendar system.
   * @return the calendar system type, null if the calendar is not defined by CLDR/LDML
   */
  public String getCalendarType();

  /**
   * Obtains a local date in this chronology from the era, year-of-era, month-of-year and day-of-month fields.
   * @param era the era of the correct type for the chronology, not null
   * @param yearOfEra the chronology year-of-era
   * @param month the chronology month-of-year
   * @param dayOfMonth the chronology day-of-month
   * @return the local date in this chronology, not null
   * @throws DateTimeException if unable to create the date
   * @throws ClassCastException if the `era` is not of the correct type for the chronology
   */
  public ChronoLocalDate date(Era era, int yearOfEra, int month, int dayOfMonth);

  /**
   * Obtains a local date in this chronology from the proleptic-year, month-of-year and day-of-month fields.
   * @param prolepticYear the chronology proleptic-year
   * @param month the chronology month-of-year
   * @param dayOfMonth the chronology day-of-month
   * @return the local date in this chronology, not null
   * @throws DateTimeException if unable to create the date
   */
  public ChronoLocalDate date(int prolepticYear, int month, int dayOfMonth);

  /**
   * Obtains a local date in this chronology from the era, year-of-era and day-of-year fields.
   * @param era the era of the correct type for the chronology, not null
   * @param yearOfEra the chronology year-of-era
   * @param dayOfYear the chronology day-of-year
   * @return the local date in this chronology, not null
   * @throws DateTimeException if unable to create the date
   * @throws ClassCastException if the `era` is not of the correct type for the chronology
   */
  public ChronoLocalDate dateYearDay(Era era, int yearOfEra, int dayOfYear);

  /**
   * Obtains a local date in this chronology from the proleptic-year and day-of-year fields.
   * @param prolepticYear the chronology proleptic-year
   * @param dayOfYear the chronology day-of-year
   * @return the local date in this chronology, not null
   * @throws DateTimeException if unable to create the date
   */
  public ChronoLocalDate dateYearDay(int prolepticYear, int dayOfYear);

  /**
   * Obtains a local date in this chronology from the epoch-day.
   * @param epochDay the epoch day
   * @return the local date in this chronology, not null
   * @throws DateTimeException if unable to create the date
   */
  public ChronoLocalDate dateEpochDay(long epochDay);

  /**
   * Obtains the current local date in this chronology from the system clock in the default time-zone.
   * @return the current local date using the system clock and default time-zone, not null
   * @throws DateTimeException if unable to create the date
   */
  public ChronoLocalDate dateNow();

  /**
   * Obtains the current local date in this chronology from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current local date using the system clock, not null
   * @throws DateTimeException if unable to create the date
   */
  public ChronoLocalDate dateNow(ZoneId zone);

  /**
   * Obtains the current local date in this chronology from the specified clock.
   * @param clock the clock to use, not null
   * @return the current local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public ChronoLocalDate dateNow(Clock clock);

  /**
   * Obtains a local date in this chronology from another temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the local date in this chronology, not null
   * @throws DateTimeException if unable to create the date
   */
  public ChronoLocalDate date(TemporalAccessor temporal);

  /**
   * Obtains a local date-time in this chronology from another temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the local date-time in this chronology, not null
   * @throws DateTimeException if unable to create the date-time
   */
  public ChronoLocalDateTime<? extends ChronoLocalDate> localDateTime(TemporalAccessor temporal);

  /**
   * Obtains a `ChronoZonedDateTime` in this chronology from another temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the zoned date-time in this chronology, not null
   * @throws DateTimeException if unable to create the date-time
   */
  public ChronoZonedDateTime<? extends ChronoLocalDate> zonedDateTime(TemporalAccessor temporal);

  /**
   * Obtains a `ChronoZonedDateTime` in this chronology from an `Instant`.
   * @param instant the instant to create the date-time from, not null
   * @param zone the time-zone, not null
   * @return the zoned date-time, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public ChronoZonedDateTime<? extends ChronoLocalDate> zonedDateTime(Instant instant, ZoneId zone);

  /**
   * Checks if the specified year is a leap year.
   * @param prolepticYear the proleptic-year to check, not validated for range
   * @return true if the year is a leap year
   */
  public boolean isLeapYear(long prolepticYear);

  /**
   * Calculates the proleptic-year given the era and year-of-era.
   * @param era the era of the correct type for the chronology, not null
   * @param yearOfEra the chronology year-of-era
   * @return the proleptic-year
   * @throws DateTimeException if unable to convert to a proleptic-year, such as if the year is invalid for the era
   * @throws ClassCastException if the `era` is not of the correct type for the chronology
   */
  public int prolepticYear(Era era, int yearOfEra);

  /**
   * Creates the chronology era object from the numeric value.
   * @param eraValue the era value
   * @return the calendar system era, not null
   * @throws DateTimeException if unable to create the era
   */
  public Era eraOf(int eraValue);

  /**
   * Gets the list of eras for the chronology.
   * @return the list of eras for the chronology, may be immutable, not null
   */
  public List<Era> eras();

  /**
   * Gets the range of valid values for the specified field.
   * @param field the field to get the range for, not null
   * @return the range of valid values for the field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   */
  public ValueRange range(ChronoField field);

  /**
   * Gets the textual representation of this chronology.
   * @param style the style of the text required, not null
   * @param locale the locale to use, not null
   * @return the text value of the chronology, not null
   */
  public String getDisplayName(TextStyle style, Locale locale);

  /**
   * Resolves parsed `ChronoField` values into a date during parsing.
   * @param fieldValues the map of fields to values, which can be updated, not null
   * @param resolverStyle the requested type of resolve, not null
   * @return the resolved date, null if insufficient information to create a date
   * @throws DateTimeException if the date cannot be resolved, typically because of a conflict in the input data
   */
  public ChronoLocalDate resolveDate(Map<TemporalField, Long> fieldValues, ResolverStyle resolverStyle);

  /**
   * Obtains a period for this chronology based on years, months and days.
   * @param years the number of years, may be negative
   * @param months the number of years, may be negative
   * @param days the number of years, may be negative
   * @return the period in terms of this chronology, not null
   */
  public ChronoPeriod period(int years, int months, int days);

  /**
   * Gets the number of seconds from the epoch of 1970-01-01T00:00:00Z.
   * @param prolepticYear the chronology proleptic-year
   * @param month the chronology month-of-year
   * @param dayOfMonth the chronology day-of-month
   * @param hour the hour-of-day, from 0 to 23
   * @param minute the minute-of-hour, from 0 to 59
   * @param second the second-of-minute, from 0 to 59
   * @param zoneOffset the zone offset, not null
   * @return the number of seconds relative to 1970-01-01T00:00:00Z, may be negative
   * @throws DateTimeException if any of the values are out of range
   */
  public long epochSecond(int prolepticYear, int month, int dayOfMonth, int hour, int minute, int second, ZoneOffset zoneOffset);

  /**
   * Gets the number of seconds from the epoch of 1970-01-01T00:00:00Z.
   * @param era the era of the correct type for the chronology, not null
   * @param yearOfEra the chronology year-of-era
   * @param month the chronology month-of-year
   * @param dayOfMonth the chronology day-of-month
   * @param hour the hour-of-day, from 0 to 23
   * @param minute the minute-of-hour, from 0 to 59
   * @param second the second-of-minute, from 0 to 59
   * @param zoneOffset the zone offset, not null
   * @return the number of seconds relative to 1970-01-01T00:00:00Z, may be negative
   * @throws DateTimeException if any of the values are out of range
   */
  public long epochSecond(Era era, int yearOfEra, int month, int dayOfMonth, int hour, int minute, int second, ZoneOffset zoneOffset);

  /**
   * Checks if this chronology is ISO based.
   * @return `true` only if all the fields of `IsoFields` are supported by this chronology. Otherwise, returns `false`.
   */
  public boolean isIsoBased();

  /**
   * Compares this chronology to another chronology.
   * @param other the other chronology to compare to, not null
   * @return the comparator value, that is this ID string compared with the `other`'s ID string unless the ID strings are equal and the chronology distinguishes instances using additional information
   */
  public int compareTo(Chronology other);

  /**
   * Checks if this chronology is equal to another chronology.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other chronology
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this chronology.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this chronology as a `String`.
   * @return a string representation of this chronology, not null
   */
  public String toString();
}
