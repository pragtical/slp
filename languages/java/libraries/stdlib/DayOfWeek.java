import java.time.DayOfWeek;

/**
 * A day-of-week, such as 'Tuesday'.
 */
public class DayOfWeek extends TemporalAccessor, TemporalAdjuster {

  /**
   * Return the DayOfWeek constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static DayOfWeek[] values();

  /**
   * Look up a DayOfWeek constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static DayOfWeek valueOf(String name);

  /**
   * The singleton instance for the day-of-week of Monday.
   */
  public static final DayOfWeek MONDAY;

  /**
   * The singleton instance for the day-of-week of Tuesday.
   */
  public static final DayOfWeek TUESDAY;

  /**
   * The singleton instance for the day-of-week of Wednesday.
   */
  public static final DayOfWeek WEDNESDAY;

  /**
   * The singleton instance for the day-of-week of Thursday.
   */
  public static final DayOfWeek THURSDAY;

  /**
   * The singleton instance for the day-of-week of Friday.
   */
  public static final DayOfWeek FRIDAY;

  /**
   * The singleton instance for the day-of-week of Saturday.
   */
  public static final DayOfWeek SATURDAY;

  /**
   * The singleton instance for the day-of-week of Sunday.
   */
  public static final DayOfWeek SUNDAY;

  /**
   * Obtains an instance of `DayOfWeek` from an `int` value.
   * @param dayOfWeek the day-of-week to represent, from 1 (Monday) to 7 (Sunday)
   * @return the day-of-week singleton, not null
   * @throws DateTimeException if the day-of-week is invalid
   */
  public static DayOfWeek of(int dayOfWeek);

  /**
   * Obtains an instance of `DayOfWeek` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the day-of-week, not null
   * @throws DateTimeException if unable to convert to a `DayOfWeek`
   */
  public static DayOfWeek from(TemporalAccessor temporal);

  /**
   * Gets the day-of-week `int` value.
   * @return the day-of-week, from 1 (Monday) to 7 (Sunday)
   */
  public int getValue();

  /**
   * Gets the textual representation, such as 'Mon' or 'Friday'.
   * @param style the length of the text required, not null
   * @param locale the locale to use, not null
   * @return the text value of the day-of-week, not null
   */
  public String getDisplayName(TextStyle style, Locale locale);

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field is supported on this day-of-week, false if not
   */
  public boolean isSupported(TemporalField field);

  /**
   * Gets the range of valid values for the specified field.
   * @param field the field to query the range for, not null
   * @return the range of valid values for the field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   */
  public ValueRange range(TemporalField field);

  /**
   * Gets the value of the specified field from this day-of-week as an `int`.
   * @param field the field to get, not null
   * @return the value for the field, within the valid range of values
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field from this day-of-week as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

  /**
   * Returns the day-of-week that is the specified number of days after this one.
   * @param days the days to add, positive or negative
   * @return the resulting day-of-week, not null
   */
  public DayOfWeek plus(long days);

  /**
   * Returns the day-of-week that is the specified number of days before this one.
   * @param days the days to subtract, positive or negative
   * @return the resulting day-of-week, not null
   */
  public DayOfWeek minus(long days);

  /**
   * Queries this day-of-week using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have this day-of-week.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);
}
