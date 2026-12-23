import java.time.Year;

/**
 * A year in the ISO-8601 calendar system, such as `2007`.
 */
public class Year extends Temporal, TemporalAdjuster, Comparable, Serializable {

  /**
   * The minimum supported year, '-999,999,999'.
   */
  public static final int MIN_VALUE;

  /**
   * The maximum supported year, '+999,999,999'.
   */
  public static final int MAX_VALUE;

  /**
   * Obtains the current year from the system clock in the default time-zone.
   * @return the current year using the system clock and default time-zone, not null
   */
  public static Year now();

  /**
   * Obtains the current year from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current year using the system clock, not null
   */
  public static Year now(ZoneId zone);

  /**
   * Obtains the current year from the specified clock.
   * @param clock the clock to use, not null
   * @return the current year, not null
   */
  public static Year now(Clock clock);

  /**
   * Obtains an instance of `Year`.
   * @param isoYear the ISO proleptic year to represent, from `MIN_VALUE` to `MAX_VALUE`
   * @return the year, not null
   * @throws DateTimeException if the field is invalid
   */
  public static Year of(int isoYear);

  /**
   * Obtains an instance of `Year` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the year, not null
   * @throws DateTimeException if unable to convert to a `Year`
   */
  public static Year from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `Year` from a text string such as `2007`.
   * @param text the text to parse such as "2007", not null
   * @return the parsed year, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static Year parse(CharSequence text);

  /**
   * Obtains an instance of `Year` from a text string using a specific formatter.
   * @param text the text to parse, not null
   * @param formatter the formatter to use, not null
   * @return the parsed year, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static Year parse(CharSequence text, DateTimeFormatter formatter);

  /**
   * Checks if the year is a leap year, according to the ISO proleptic calendar system rules.
   * @param year the year to check
   * @return true if the year is leap, false otherwise
   */
  public static boolean isLeap(long year);

  /**
   * Gets the year value.
   * @return the year, `MIN_VALUE` to `MAX_VALUE`
   */
  public int getValue();

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field is supported on this year, false if not
   */
  public boolean isSupported(TemporalField field);

  /**
   * Checks if the specified unit is supported.
   * @param unit the unit to check, null returns false
   * @return true if the unit can be added/subtracted, false if not
   */
  public boolean isSupported(TemporalUnit unit);

  /**
   * Gets the range of valid values for the specified field.
   * @param field the field to query the range for, not null
   * @return the range of valid values for the field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   */
  public ValueRange range(TemporalField field);

  /**
   * Gets the value of the specified field from this year as an `int`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field from this year as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

  /**
   * Checks if the year is a leap year, according to the ISO proleptic calendar system rules.
   * @return true if the year is leap, false otherwise
   */
  public boolean isLeap();

  /**
   * Checks if the month-day is valid for this year.
   * @param monthDay the month-day to validate, null returns false
   * @return true if the month and day are valid for this year
   */
  public boolean isValidMonthDay(MonthDay monthDay);

  /**
   * Gets the length of this year in days.
   * @return the length of this year in days, 365 or 366
   */
  public int length();

  /**
   * Returns an adjusted copy of this year.
   * @param adjuster the adjuster to use, not null
   * @return a `Year` based on `this` with the adjustment made, not null
   * @throws DateTimeException if the adjustment cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Year with(TemporalAdjuster adjuster);

  /**
   * Returns a copy of this year with the specified field set to a new value.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return a `Year` based on `this` with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Year with(TemporalField field, long newValue);

  /**
   * Returns a copy of this year with the specified amount added.
   * @param amountToAdd the amount to add, not null
   * @return a `Year` based on this year with the addition made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Year plus(TemporalAmount amountToAdd);

  /**
   * Returns a copy of this year with the specified amount added.
   * @param amountToAdd the amount of the unit to add to the result, may be negative
   * @param unit the unit of the amount to add, not null
   * @return a `Year` based on this year with the specified amount added, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Year plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns a copy of this `Year` with the specified number of years added.
   * @param yearsToAdd the years to add, may be negative
   * @return a `Year` based on this year with the years added, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public Year plusYears(long yearsToAdd);

  /**
   * Returns a copy of this year with the specified amount subtracted.
   * @param amountToSubtract the amount to subtract, not null
   * @return a `Year` based on this year with the subtraction made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Year minus(TemporalAmount amountToSubtract);

  /**
   * Returns a copy of this year with the specified amount subtracted.
   * @param amountToSubtract the amount of the unit to subtract from the result, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return a `Year` based on this year with the specified amount subtracted, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Year minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Returns a copy of this `Year` with the specified number of years subtracted.
   * @param yearsToSubtract the years to subtract, may be negative
   * @return a `Year` based on this year with the year subtracted, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public Year minusYears(long yearsToSubtract);

  /**
   * Queries this year using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have this year.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Calculates the amount of time until another year in terms of the specified unit.
   * @param endExclusive the end date, exclusive, which is converted to a `Year`, not null
   * @param unit the unit to measure the amount in, not null
   * @return the amount of time between this year and the end year
   * @throws DateTimeException if the amount cannot be calculated, or the end temporal cannot be converted to a `Year`
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long until(Temporal endExclusive, TemporalUnit unit);

  /**
   * Formats this year using the specified formatter.
   * @param formatter the formatter to use, not null
   * @return the formatted year string, not null
   * @throws DateTimeException if an error occurs during printing
   */
  public String format(DateTimeFormatter formatter);

  /**
   * Combines this year with a day-of-year to create a `LocalDate`.
   * @param dayOfYear the day-of-year to use, from 1 to 365-366
   * @return the local date formed from this year and the specified date of year, not null
   * @throws DateTimeException if the day of year is zero or less, 366 or greater or equal to 366 and this is not a leap year
   */
  public LocalDate atDay(int dayOfYear);

  /**
   * Combines this year with a month to create a `YearMonth`.
   * @param month the month-of-year to use, not null
   * @return the year-month formed from this year and the specified month, not null
   */
  public YearMonth atMonth(Month month);

  /**
   * Combines this year with a month to create a `YearMonth`.
   * @param month the month-of-year to use, from 1 (January) to 12 (December)
   * @return the year-month formed from this year and the specified month, not null
   * @throws DateTimeException if the month is invalid
   */
  public YearMonth atMonth(int month);

  /**
   * Combines this year with a month-day to create a `LocalDate`.
   * @param monthDay the month-day to use, not null
   * @return the local date formed from this year and the specified month-day, not null
   */
  public LocalDate atMonthDay(MonthDay monthDay);

  /**
   * Compares this year to another year.
   * @param other the other year to compare to, not null
   * @return the comparator value, that is less than zero if this is before `other`, zero if they are equal, or greater than zero if this is after `other`
   */
  public int compareTo(Year other);

  /**
   * Checks if this year is after the specified year.
   * @param other the other year to compare to, not null
   * @return true if this is after the specified year
   */
  public boolean isAfter(Year other);

  /**
   * Checks if this year is before the specified year.
   * @param other the other year to compare to, not null
   * @return true if this point is before the specified year
   */
  public boolean isBefore(Year other);

  /**
   * Checks if this year is equal to another year.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other year
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this year.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this year as a `String`.
   * @return a string representation of this year, not null
   */
  public String toString();
}
