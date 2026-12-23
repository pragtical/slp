import java.time.temporal.ChronoField;

/**
 * A standard set of fields.
 */
public class ChronoField extends TemporalField {

  /**
   * Return the ChronoField constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static ChronoField[] values();

  /**
   * Look up a ChronoField constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static ChronoField valueOf(String name);

  /**
   * The nano-of-second.
   */
  public static final ChronoField NANO_OF_SECOND;

  /**
   * The nano-of-day.
   */
  public static final ChronoField NANO_OF_DAY;

  /**
   * The micro-of-second.
   */
  public static final ChronoField MICRO_OF_SECOND;

  /**
   * The micro-of-day.
   */
  public static final ChronoField MICRO_OF_DAY;

  /**
   * The milli-of-second.
   */
  public static final ChronoField MILLI_OF_SECOND;

  /**
   * The milli-of-day.
   */
  public static final ChronoField MILLI_OF_DAY;

  /**
   * The second-of-minute.
   */
  public static final ChronoField SECOND_OF_MINUTE;

  /**
   * The second-of-day.
   */
  public static final ChronoField SECOND_OF_DAY;

  /**
   * The minute-of-hour.
   */
  public static final ChronoField MINUTE_OF_HOUR;

  /**
   * The minute-of-day.
   */
  public static final ChronoField MINUTE_OF_DAY;

  /**
   * The hour-of-am-pm.
   */
  public static final ChronoField HOUR_OF_AMPM;

  /**
   * The clock-hour-of-am-pm.
   */
  public static final ChronoField CLOCK_HOUR_OF_AMPM;

  /**
   * The hour-of-day.
   */
  public static final ChronoField HOUR_OF_DAY;

  /**
   * The clock-hour-of-day.
   */
  public static final ChronoField CLOCK_HOUR_OF_DAY;

  /**
   * The am-pm-of-day.
   */
  public static final ChronoField AMPM_OF_DAY;

  /**
   * The day-of-week, such as Tuesday.
   */
  public static final ChronoField DAY_OF_WEEK;

  /**
   * The aligned day-of-week within a month.
   */
  public static final ChronoField ALIGNED_DAY_OF_WEEK_IN_MONTH;

  /**
   * The aligned day-of-week within a year.
   */
  public static final ChronoField ALIGNED_DAY_OF_WEEK_IN_YEAR;

  /**
   * The day-of-month.
   */
  public static final ChronoField DAY_OF_MONTH;

  /**
   * The day-of-year.
   */
  public static final ChronoField DAY_OF_YEAR;

  /**
   * The epoch-day, based on the Java epoch of 1970-01-01 (ISO).
   */
  public static final ChronoField EPOCH_DAY;

  /**
   * The aligned week within a month.
   */
  public static final ChronoField ALIGNED_WEEK_OF_MONTH;

  /**
   * The aligned week within a year.
   */
  public static final ChronoField ALIGNED_WEEK_OF_YEAR;

  /**
   * The month-of-year, such as March.
   */
  public static final ChronoField MONTH_OF_YEAR;

  /**
   * The proleptic-month based, counting months sequentially from year 0.
   */
  public static final ChronoField PROLEPTIC_MONTH;

  /**
   * The year within the era.
   */
  public static final ChronoField YEAR_OF_ERA;

  /**
   * The proleptic year, such as 2012.
   */
  public static final ChronoField YEAR;

  /**
   * The era.
   */
  public static final ChronoField ERA;

  /**
   * The instant epoch-seconds.
   */
  public static final ChronoField INSTANT_SECONDS;

  /**
   * The offset from UTC/Greenwich.
   */
  public static final ChronoField OFFSET_SECONDS;

  /**
   * Gets the display name for the field in the requested locale.
   * @param locale the locale to use, not null
   * @return the display name for the locale or a suitable default, not null
   */
  public String getDisplayName(Locale locale);

  /**
   * Gets the unit that the field is measured in.
   * @return the unit defining the base unit of the field, not null
   */
  public TemporalUnit getBaseUnit();

  /**
   * Gets the range that the field is bound by.
   * @return the unit defining the range of the field, not null
   */
  public TemporalUnit getRangeUnit();

  /**
   * Gets the range of valid values for the field.
   * @return the range of valid values for the field, not null
   */
  public ValueRange range();

  /**
   * Checks if this field represents a component of a date.
   * @return true if it is a component of a date
   */
  public boolean isDateBased();

  /**
   * Checks if this field represents a component of a time.
   * @return true if it is a component of a time
   */
  public boolean isTimeBased();

  /**
   * Checks that the specified value is valid for this field.
   * @param value the value to check
   * @return the value that was passed in
   */
  public long checkValidValue(long value);

  /**
   * Checks that the specified value is valid and fits in an `int`.
   * @param value the value to check
   * @return the value that was passed in
   */
  public int checkValidIntValue(long value);

  /**
   * Checks if this field is supported by the temporal object.
   * @param temporal the temporal object to query, not null
   * @return true if the date-time can be queried for this field, false if not
   */
  public boolean isSupportedBy(TemporalAccessor temporal);

  /**
   * Get the range of valid values for this field using the temporal object to refine the result.
   * @param temporal the temporal object used to refine the result, not null
   * @return the range of valid values for this field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported by the temporal
   */
  public ValueRange rangeRefinedBy(TemporalAccessor temporal);

  /**
   * Gets the value of this field from the specified temporal object.
   * @param temporal the temporal object to query, not null
   * @return the value of this field, not null
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported by the temporal
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getFrom(TemporalAccessor temporal);

  /**
   * Returns a copy of the specified temporal object with the value of this field set.
   * @param temporal the temporal object to adjust, not null
   * @param newValue the new value of the field
   * @return the adjusted temporal object, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported by the temporal
   * @throws ArithmeticException if numeric overflow occurs
   */
  public R adjustInto(R temporal, long newValue);

  /**
   * Gets a descriptive name for the field.
   * @return the name of the field, not null
   */
  public String toString();
}
