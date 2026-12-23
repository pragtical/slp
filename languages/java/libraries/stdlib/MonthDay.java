import java.time.MonthDay;

/**
 * A month-day in the ISO-8601 calendar system, such as `--12-03`.
 */
public class MonthDay extends TemporalAccessor, TemporalAdjuster, Comparable, Serializable {

  /**
   * Obtains the current month-day from the system clock in the default time-zone.
   * @return the current month-day using the system clock and default time-zone, not null
   */
  public static MonthDay now();

  /**
   * Obtains the current month-day from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current month-day using the system clock, not null
   */
  public static MonthDay now(ZoneId zone);

  /**
   * Obtains the current month-day from the specified clock.
   * @param clock the clock to use, not null
   * @return the current month-day, not null
   */
  public static MonthDay now(Clock clock);

  /**
   * Obtains an instance of `MonthDay`.
   * @param month the month-of-year to represent, not null
   * @param dayOfMonth the day-of-month to represent, from 1 to 31
   * @return the month-day, not null
   * @throws DateTimeException if the value of any field is out of range, or if the day-of-month is invalid for the month
   */
  public static MonthDay of(Month month, int dayOfMonth);

  /**
   * Obtains an instance of `MonthDay`.
   * @param month the month-of-year to represent, from 1 (January) to 12 (December)
   * @param dayOfMonth the day-of-month to represent, from 1 to 31
   * @return the month-day, not null
   * @throws DateTimeException if the value of any field is out of range, or if the day-of-month is invalid for the month
   */
  public static MonthDay of(int month, int dayOfMonth);

  /**
   * Obtains an instance of `MonthDay` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the month-day, not null
   * @throws DateTimeException if unable to convert to a `MonthDay`
   */
  public static MonthDay from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `MonthDay` from a text string such as `--12-03`.
   * @param text the text to parse such as "--12-03", not null
   * @return the parsed month-day, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static MonthDay parse(CharSequence text);

  /**
   * Obtains an instance of `MonthDay` from a text string using a specific formatter.
   * @param text the text to parse, not null
   * @param formatter the formatter to use, not null
   * @return the parsed month-day, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static MonthDay parse(CharSequence text, DateTimeFormatter formatter);

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field is supported on this month-day, false if not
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
   * Gets the value of the specified field from this month-day as an `int`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field from this month-day as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

  /**
   * Gets the month-of-year field from 1 to 12.
   * @return the month-of-year, from 1 to 12
   */
  public int getMonthValue();

  /**
   * Gets the month-of-year field using the `Month` enum.
   * @return the month-of-year, not null
   */
  public Month getMonth();

  /**
   * Gets the day-of-month field.
   * @return the day-of-month, from 1 to 31
   */
  public int getDayOfMonth();

  /**
   * Checks if the year is valid for this month-day.
   * @param year the year to validate
   * @return true if the year is valid for this month-day
   */
  public boolean isValidYear(int year);

  /**
   * Returns a copy of this `MonthDay` with the month-of-year altered.
   * @param month the month-of-year to set in the returned month-day, from 1 (January) to 12 (December)
   * @return a `MonthDay` based on this month-day with the requested month, not null
   * @throws DateTimeException if the month-of-year value is invalid
   */
  public MonthDay withMonth(int month);

  /**
   * Returns a copy of this `MonthDay` with the month-of-year altered.
   * @param month the month-of-year to set in the returned month-day, not null
   * @return a `MonthDay` based on this month-day with the requested month, not null
   */
  public MonthDay with(Month month);

  /**
   * Returns a copy of this `MonthDay` with the day-of-month altered.
   * @param dayOfMonth the day-of-month to set in the return month-day, from 1 to 31
   * @return a `MonthDay` based on this month-day with the requested day, not null
   * @throws DateTimeException if the day-of-month value is invalid, or if the day-of-month is invalid for the month
   */
  public MonthDay withDayOfMonth(int dayOfMonth);

  /**
   * Queries this month-day using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have this month-day.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Formats this month-day using the specified formatter.
   * @param formatter the formatter to use, not null
   * @return the formatted month-day string, not null
   * @throws DateTimeException if an error occurs during printing
   */
  public String format(DateTimeFormatter formatter);

  /**
   * Combines this month-day with a year to create a `LocalDate`.
   * @param year the year to use, from MIN_YEAR to MAX_YEAR
   * @return the local date formed from this month-day and the specified year, not null
   * @throws DateTimeException if the year is outside the valid range of years
   */
  public LocalDate atYear(int year);

  /**
   * Compares this month-day to another month-day.
   * @param other the other month-day to compare to, not null
   * @return the comparator value, that is less than zero if this is before `other`, zero if they are equal, greater than zero if this is after `other`
   */
  public int compareTo(MonthDay other);

  /**
   * Checks if this month-day is after the specified month-day.
   * @param other the other month-day to compare to, not null
   * @return true if this is after the specified month-day
   */
  public boolean isAfter(MonthDay other);

  /**
   * Checks if this month-day is before the specified month-day.
   * @param other the other month-day to compare to, not null
   * @return true if this point is before the specified month-day
   */
  public boolean isBefore(MonthDay other);

  /**
   * Checks if this month-day is equal to another month-day.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other month-day
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this month-day.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this month-day as a `String`, such as `--12-03`.
   * @return a string representation of this month-day, not null
   */
  public String toString();
}
