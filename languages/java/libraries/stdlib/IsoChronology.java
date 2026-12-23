import java.time.chrono.IsoChronology;

/**
 * The ISO calendar system.
 */
public class IsoChronology extends AbstractChronology, Serializable {

  /**
   * Singleton instance of the ISO chronology.
   */
  public static final IsoChronology INSTANCE;

  /**
   * Gets the ID of the chronology - 'ISO'.
   * @return the chronology ID - 'ISO'
   */
  public String getId();

  /**
   * Gets the calendar type of the underlying calendar system - 'iso8601'.
   * @return the calendar system type - 'iso8601'
   */
  public String getCalendarType();

  /**
   * Obtains an ISO local date from the era, year-of-era, month-of-year and day-of-month fields.
   * @param era the ISO era, not null
   * @param yearOfEra the ISO year-of-era
   * @param month the ISO month-of-year
   * @param dayOfMonth the ISO day-of-month
   * @return the ISO local date, not null
   * @throws DateTimeException if unable to create the date
   * @throws ClassCastException if the type of `era` is not `IsoEra`
   */
  public LocalDate date(Era era, int yearOfEra, int month, int dayOfMonth);

  /**
   * Obtains an ISO local date from the proleptic-year, month-of-year and day-of-month fields.
   * @param prolepticYear the ISO proleptic-year
   * @param month the ISO month-of-year
   * @param dayOfMonth the ISO day-of-month
   * @return the ISO local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public LocalDate date(int prolepticYear, int month, int dayOfMonth);

  /**
   * Obtains an ISO local date from the era, year-of-era and day-of-year fields.
   * @param era the ISO era, not null
   * @param yearOfEra the ISO year-of-era
   * @param dayOfYear the ISO day-of-year
   * @return the ISO local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public LocalDate dateYearDay(Era era, int yearOfEra, int dayOfYear);

  /**
   * Obtains an ISO local date from the proleptic-year and day-of-year fields.
   * @param prolepticYear the ISO proleptic-year
   * @param dayOfYear the ISO day-of-year
   * @return the ISO local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public LocalDate dateYearDay(int prolepticYear, int dayOfYear);

  /**
   * Obtains an ISO local date from the epoch-day.
   * @param epochDay the epoch day
   * @return the ISO local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public LocalDate dateEpochDay(long epochDay);

  /**
   * Obtains an ISO local date from another date-time object.
   * @param temporal the date-time object to convert, not null
   * @return the ISO local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public LocalDate date(TemporalAccessor temporal);

  /**
   * Gets the number of seconds from the epoch of 1970-01-01T00:00:00Z.
   * @param prolepticYear the year, from MIN_YEAR to MAX_YEAR
   * @param month the month-of-year, from 1 to 12
   * @param dayOfMonth the day-of-month, from 1 to 31
   * @param hour the hour-of-day, from 0 to 23
   * @param minute the minute-of-hour, from 0 to 59
   * @param second the second-of-minute, from 0 to 59
   * @param zoneOffset the zone offset, not null
   * @return the number of seconds relative to 1970-01-01T00:00:00Z, may be negative
   * @throws DateTimeException if the value of any argument is out of range, or if the day-of-month is invalid for the month-of-year
   */
  public long epochSecond(int prolepticYear, int month, int dayOfMonth, int hour, int minute, int second, ZoneOffset zoneOffset);

  /**
   * Obtains an ISO local date-time from another date-time object.
   * @param temporal the date-time object to convert, not null
   * @return the ISO local date-time, not null
   * @throws DateTimeException if unable to create the date-time
   */
  public LocalDateTime localDateTime(TemporalAccessor temporal);

  /**
   * Obtains an ISO zoned date-time from another date-time object.
   * @param temporal the date-time object to convert, not null
   * @return the ISO zoned date-time, not null
   * @throws DateTimeException if unable to create the date-time
   */
  public ZonedDateTime zonedDateTime(TemporalAccessor temporal);

  /**
   * Obtains an ISO zoned date-time in this chronology from an `Instant`.
   * @param instant the instant to create the date-time from, not null
   * @param zone the time-zone, not null
   * @return the zoned date-time, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public ZonedDateTime zonedDateTime(Instant instant, ZoneId zone);

  /**
   * Obtains the current ISO local date from the system clock in the default time-zone.
   * @return the current ISO local date using the system clock and default time-zone, not null
   * @throws DateTimeException if unable to create the date
   */
  public LocalDate dateNow();

  /**
   * Obtains the current ISO local date from the system clock in the specified time-zone.
   * @return the current ISO local date using the system clock, not null
   * @throws DateTimeException if unable to create the date
   */
  public LocalDate dateNow(ZoneId zone);

  /**
   * Obtains the current ISO local date from the specified clock.
   * @param clock the clock to use, not null
   * @return the current ISO local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public LocalDate dateNow(Clock clock);

  /**
   * Checks if the year is a leap year, according to the ISO proleptic calendar system rules.
   * @param prolepticYear the ISO proleptic year to check
   * @return true if the year is leap, false otherwise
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
  public IsoEra eraOf(int eraValue);

  /**
   * Gets the list of eras for the chronology.
   * @return the list of eras for the chronology, may be immutable, not null
   */
  public List<Era> eras();

  /**
   * Resolves parsed `ChronoField` values into a date during parsing.
   * @param fieldValues the map of fields to values, which can be updated, not null
   * @param resolverStyle the requested type of resolve, not null
   * @return the resolved date, null if insufficient information to create a date
   * @throws DateTimeException if the date cannot be resolved, typically because of a conflict in the input data
   */
  public LocalDate resolveDate(Map<TemporalField, Long> fieldValues, ResolverStyle resolverStyle);

  /**
   * Gets the range of valid values for the specified field.
   * @param field the field to get the range for, not null
   * @return the range of valid values for the field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   */
  public ValueRange range(ChronoField field);

  /**
   * Obtains a period for this chronology based on years, months and days.
   * @param years the number of years, may be negative
   * @param months the number of years, may be negative
   * @param days the number of years, may be negative
   * @return the ISO period, not null
   */
  public Period period(int years, int months, int days);

  /**
   * `IsoChronology` is an ISO based chronology, which supports fields in `IsoFields`, such as `DAY_OF_QUARTER` and `QUARTER_OF_YEAR`.
   * @return `true`
   */
  public boolean isIsoBased();
}
