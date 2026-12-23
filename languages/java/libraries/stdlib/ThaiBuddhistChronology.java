import java.time.chrono.ThaiBuddhistChronology;

/**
 * The Thai Buddhist calendar system.
 */
public class ThaiBuddhistChronology extends AbstractChronology, Serializable {

  /**
   * Singleton instance of the Buddhist chronology.
   */
  public static final ThaiBuddhistChronology INSTANCE;

  /**
   * Gets the ID of the chronology - 'ThaiBuddhist'.
   * @return the chronology ID - 'ThaiBuddhist'
   */
  public String getId();

  /**
   * Gets the calendar type of the underlying calendar system - 'buddhist'.
   * @return the calendar system type - 'buddhist'
   */
  public String getCalendarType();

  /**
   * Obtains a local date in Thai Buddhist calendar system from the era, year-of-era, month-of-year and day-of-month fields.
   * @param era the Thai Buddhist era, not null
   * @param yearOfEra the year-of-era
   * @param month the month-of-year
   * @param dayOfMonth the day-of-month
   * @return the Thai Buddhist local date, not null
   * @throws DateTimeException if unable to create the date
   * @throws ClassCastException if the `era` is not a `ThaiBuddhistEra`
   */
  public ThaiBuddhistDate date(Era era, int yearOfEra, int month, int dayOfMonth);

  /**
   * Obtains a local date in Thai Buddhist calendar system from the proleptic-year, month-of-year and day-of-month fields.
   * @param prolepticYear the proleptic-year
   * @param month the month-of-year
   * @param dayOfMonth the day-of-month
   * @return the Thai Buddhist local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public ThaiBuddhistDate date(int prolepticYear, int month, int dayOfMonth);

  /**
   * Obtains a local date in Thai Buddhist calendar system from the era, year-of-era and day-of-year fields.
   * @param era the Thai Buddhist era, not null
   * @param yearOfEra the year-of-era
   * @param dayOfYear the day-of-year
   * @return the Thai Buddhist local date, not null
   * @throws DateTimeException if unable to create the date
   * @throws ClassCastException if the `era` is not a `ThaiBuddhistEra`
   */
  public ThaiBuddhistDate dateYearDay(Era era, int yearOfEra, int dayOfYear);

  /**
   * Obtains a local date in Thai Buddhist calendar system from the proleptic-year and day-of-year fields.
   * @param prolepticYear the proleptic-year
   * @param dayOfYear the day-of-year
   * @return the Thai Buddhist local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public ThaiBuddhistDate dateYearDay(int prolepticYear, int dayOfYear);

  /**
   * Obtains a local date in the Thai Buddhist calendar system from the epoch-day.
   * @param epochDay the epoch day
   * @return the Thai Buddhist local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public ThaiBuddhistDate dateEpochDay(long epochDay);

  /**
   * Obtains the current local date in this chronology from the system clock in the default time-zone.
   * @return the current local date using the system clock and default time-zone, not null
   * @throws DateTimeException if unable to create the date
   */
  public ThaiBuddhistDate dateNow();

  /**
   * Obtains the current local date in this chronology from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current local date using the system clock, not null
   * @throws DateTimeException if unable to create the date
   */
  public ThaiBuddhistDate dateNow(ZoneId zone);

  /**
   * Obtains the current local date in this chronology from the specified clock.
   * @param clock the clock to use, not null
   * @return the current local date, not null
   * @throws DateTimeException if unable to create the date
   */
  public ThaiBuddhistDate dateNow(Clock clock);

  /**
   * Obtains a local date in this chronology from another temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the local date in this chronology, not null
   * @throws DateTimeException if unable to create the date
   */
  public ThaiBuddhistDate date(TemporalAccessor temporal);

  /**
   * Obtains a local date-time in this chronology from another temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the local date-time in this chronology, not null
   * @throws DateTimeException if unable to create the date-time
   */
  public ChronoLocalDateTime<ThaiBuddhistDate> localDateTime(TemporalAccessor temporal);

  /**
   * Obtains a `ChronoZonedDateTime` in this chronology from another temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the zoned date-time in this chronology, not null
   * @throws DateTimeException if unable to create the date-time
   */
  public ChronoZonedDateTime<ThaiBuddhistDate> zonedDateTime(TemporalAccessor temporal);

  /**
   * Obtains a `ChronoZonedDateTime` in this chronology from an `Instant`.
   * @param instant the instant to create the date-time from, not null
   * @param zone the time-zone, not null
   * @return the zoned date-time, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public ChronoZonedDateTime<ThaiBuddhistDate> zonedDateTime(Instant instant, ZoneId zone);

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
  public ThaiBuddhistEra eraOf(int eraValue);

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
  public ThaiBuddhistDate resolveDate(Map<TemporalField, Long> fieldValues, ResolverStyle resolverStyle);

  /**
   * `ThaiBuddhistChronology` is an ISO based chronology, which supports fields in `IsoFields`, such as `DAY_OF_QUARTER` and `QUARTER_OF_YEAR`.
   * @return `true`
   */
  public boolean isIsoBased();
}
