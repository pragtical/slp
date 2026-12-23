import java.time.chrono.JapaneseChronology;

/**
 * The Japanese Imperial calendar system.
 */
public class JapaneseChronology extends AbstractChronology, Serializable {

  /**
   * Singleton instance for Japanese chronology.
   */
  public static final JapaneseChronology INSTANCE;

  /**
   * Gets the ID of the chronology - 'Japanese'.
   * @return the chronology ID - 'Japanese'
   */
  public String getId();

  /**
   * Gets the calendar type of the underlying calendar system - 'japanese'.
   * @return the calendar system type - 'japanese'
   */
  public String getCalendarType();

  /**
   * Obtains a local date in Japanese calendar system from the era, year-of-era, month-of-year and day-of-month fields.
   * @param era the Japanese era, not null
   * @param yearOfEra the year-of-era
   * @param month the month-of-year
   * @param dayOfMonth the day-of-month
   * @return the Japanese local date, not null
   * @throws DateTimeException if unable to create the date
   * @throws ClassCastException if the `era` is not a `JapaneseEra`
   */
  public JapaneseDate date(Era era, int yearOfEra, int month, int dayOfMonth);

  /**
   * Obtains a local date in Japanese calendar system from the proleptic-year, month-of-year and day-of-month fields.
   * @param prolepticYear the proleptic-year
   * @param month the month-of-year
   * @param dayOfMonth the day-of-month
   * @return the Japanese local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public JapaneseDate date(int prolepticYear, int month, int dayOfMonth);

  /**
   * Obtains a local date in Japanese calendar system from the era, year-of-era and day-of-year fields.
   * @param era the Japanese era, not null
   * @param yearOfEra the year-of-era
   * @param dayOfYear the day-of-year
   * @return the Japanese local date, not null
   * @throws DateTimeException if unable to create the date
   * @throws ClassCastException if the `era` is not a `JapaneseEra`
   */
  public JapaneseDate dateYearDay(Era era, int yearOfEra, int dayOfYear);

  /**
   * Obtains a local date in Japanese calendar system from the proleptic-year and day-of-year fields.
   * @param prolepticYear the proleptic-year
   * @param dayOfYear the day-of-year
   * @return the Japanese local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public JapaneseDate dateYearDay(int prolepticYear, int dayOfYear);

  /**
   * Obtains a local date in the Japanese calendar system from the epoch-day.
   * @param epochDay the epoch day
   * @return the Japanese local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public JapaneseDate dateEpochDay(long epochDay);

  /**
   * Obtains the current local date in this chronology from the system clock in the default time-zone.
   * @return the current local date using the system clock and default time-zone, not null
   * @throws DateTimeException if unable to create the date
   */
  public JapaneseDate dateNow();

  /**
   * Obtains the current local date in this chronology from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current local date using the system clock, not null
   * @throws DateTimeException if unable to create the date
   */
  public JapaneseDate dateNow(ZoneId zone);

  /**
   * Obtains the current local date in this chronology from the specified clock.
   * @param clock the clock to use, not null
   * @return the current local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public JapaneseDate dateNow(Clock clock);

  /**
   * Obtains a local date in this chronology from another temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the local date in this chronology, not null
   * @throws DateTimeException if unable to create the date
   */
  public JapaneseDate date(TemporalAccessor temporal);

  /**
   * Obtains a local date-time in this chronology from another temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the local date-time in this chronology, not null
   * @throws DateTimeException if unable to create the date-time
   */
  public ChronoLocalDateTime<JapaneseDate> localDateTime(TemporalAccessor temporal);

  /**
   * Obtains a `ChronoZonedDateTime` in this chronology from another temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the zoned date-time in this chronology, not null
   * @throws DateTimeException if unable to create the date-time
   */
  public ChronoZonedDateTime<JapaneseDate> zonedDateTime(TemporalAccessor temporal);

  /**
   * Obtains a `ChronoZonedDateTime` in this chronology from an `Instant`.
   * @param instant the instant to create the date-time from, not null
   * @param zone the time-zone, not null
   * @return the zoned date-time, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public ChronoZonedDateTime<JapaneseDate> zonedDateTime(Instant instant, ZoneId zone);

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
   * Returns the calendar system era object from the given numeric value.
   * @param eraValue the era value
   * @return the Japanese `Era` for the given numeric era value
   * @throws DateTimeException if `eraValue` is invalid
   */
  public JapaneseEra eraOf(int eraValue);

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
   * Resolves parsed `ChronoField` values into a date during parsing.
   * @param fieldValues the map of fields to values, which can be updated, not null
   * @param resolverStyle the requested type of resolve, not null
   * @return the resolved date, null if insufficient information to create a date
   * @throws java.time.DateTimeException if the date cannot be resolved, typically because of a conflict in the input data
   */
  public JapaneseDate resolveDate(Map<TemporalField, Long> fieldValues, ResolverStyle resolverStyle);

  /**
   * `JapaneseChronology` is an ISO based chronology, which supports fields in `IsoFields`, such as `DAY_OF_QUARTER` and `QUARTER_OF_YEAR`.
   * @return `true`
   */
  public boolean isIsoBased();
}
