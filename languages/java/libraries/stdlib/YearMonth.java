import java.time.YearMonth;

/**
 * A year-month in the ISO-8601 calendar system, such as `2007-12`.
 */
public class YearMonth extends Temporal, TemporalAdjuster, Comparable, Serializable {

  /**
   * Obtains the current year-month from the system clock in the default time-zone.
   * @return the current year-month using the system clock and default time-zone, not null
   */
  public static YearMonth now();

  /**
   * Obtains the current year-month from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current year-month using the system clock, not null
   */
  public static YearMonth now(ZoneId zone);

  /**
   * Obtains the current year-month from the specified clock.
   * @param clock the clock to use, not null
   * @return the current year-month, not null
   */
  public static YearMonth now(Clock clock);

  /**
   * Obtains an instance of `YearMonth` from a year and month.
   * @param year the year to represent, from MIN_YEAR to MAX_YEAR
   * @param month the month-of-year to represent, not null
   * @return the year-month, not null
   * @throws DateTimeException if the year value is invalid
   */
  public static YearMonth of(int year, Month month);

  /**
   * Obtains an instance of `YearMonth` from a year and month.
   * @param year the year to represent, from MIN_YEAR to MAX_YEAR
   * @param month the month-of-year to represent, from 1 (January) to 12 (December)
   * @return the year-month, not null
   * @throws DateTimeException if either field value is invalid
   */
  public static YearMonth of(int year, int month);

  /**
   * Obtains an instance of `YearMonth` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the year-month, not null
   * @throws DateTimeException if unable to convert to a `YearMonth`
   */
  public static YearMonth from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `YearMonth` from a text string such as `2007-12`.
   * @param text the text to parse such as "2007-12", not null
   * @return the parsed year-month, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static YearMonth parse(CharSequence text);

  /**
   * Obtains an instance of `YearMonth` from a text string using a specific formatter.
   * @param text the text to parse, not null
   * @param formatter the formatter to use, not null
   * @return the parsed year-month, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static YearMonth parse(CharSequence text, DateTimeFormatter formatter);

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field is supported on this year-month, false if not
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
   * Gets the value of the specified field from this year-month as an `int`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field from this year-month as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

  /**
   * Gets the year field.
   * @return the year, from MIN_YEAR to MAX_YEAR
   */
  public int getYear();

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
   * Checks if the year is a leap year, according to the ISO proleptic calendar system rules.
   * @return true if the year is leap, false otherwise
   */
  public boolean isLeapYear();

  /**
   * Checks if the day-of-month is valid for this year-month.
   * @param dayOfMonth the day-of-month to validate, from 1 to 31, invalid value returns false
   * @return true if the day is valid for this year-month
   */
  public boolean isValidDay(int dayOfMonth);

  /**
   * Returns the length of the month, taking account of the year.
   * @return the length of the month in days, from 28 to 31
   */
  public int lengthOfMonth();

  /**
   * Returns the length of the year.
   * @return 366 if the year is leap, 365 otherwise
   */
  public int lengthOfYear();

  /**
   * Returns an adjusted copy of this year-month.
   * @param adjuster the adjuster to use, not null
   * @return a `YearMonth` based on `this` with the adjustment made, not null
   * @throws DateTimeException if the adjustment cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public YearMonth with(TemporalAdjuster adjuster);

  /**
   * Returns a copy of this year-month with the specified field set to a new value.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return a `YearMonth` based on `this` with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public YearMonth with(TemporalField field, long newValue);

  /**
   * Returns a copy of this `YearMonth` with the year altered.
   * @param year the year to set in the returned year-month, from MIN_YEAR to MAX_YEAR
   * @return a `YearMonth` based on this year-month with the requested year, not null
   * @throws DateTimeException if the year value is invalid
   */
  public YearMonth withYear(int year);

  /**
   * Returns a copy of this `YearMonth` with the month-of-year altered.
   * @param month the month-of-year to set in the returned year-month, from 1 (January) to 12 (December)
   * @return a `YearMonth` based on this year-month with the requested month, not null
   * @throws DateTimeException if the month-of-year value is invalid
   */
  public YearMonth withMonth(int month);

  /**
   * Returns a copy of this year-month with the specified amount added.
   * @param amountToAdd the amount to add, not null
   * @return a `YearMonth` based on this year-month with the addition made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public YearMonth plus(TemporalAmount amountToAdd);

  /**
   * Returns a copy of this year-month with the specified amount added.
   * @param amountToAdd the amount of the unit to add to the result, may be negative
   * @param unit the unit of the amount to add, not null
   * @return a `YearMonth` based on this year-month with the specified amount added, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public YearMonth plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns a copy of this `YearMonth` with the specified number of years added.
   * @param yearsToAdd the years to add, may be negative
   * @return a `YearMonth` based on this year-month with the years added, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public YearMonth plusYears(long yearsToAdd);

  /**
   * Returns a copy of this `YearMonth` with the specified number of months added.
   * @param monthsToAdd the months to add, may be negative
   * @return a `YearMonth` based on this year-month with the months added, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public YearMonth plusMonths(long monthsToAdd);

  /**
   * Returns a copy of this year-month with the specified amount subtracted.
   * @param amountToSubtract the amount to subtract, not null
   * @return a `YearMonth` based on this year-month with the subtraction made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public YearMonth minus(TemporalAmount amountToSubtract);

  /**
   * Returns a copy of this year-month with the specified amount subtracted.
   * @param amountToSubtract the amount of the unit to subtract from the result, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return a `YearMonth` based on this year-month with the specified amount subtracted, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public YearMonth minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Returns a copy of this `YearMonth` with the specified number of years subtracted.
   * @param yearsToSubtract the years to subtract, may be negative
   * @return a `YearMonth` based on this year-month with the years subtracted, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public YearMonth minusYears(long yearsToSubtract);

  /**
   * Returns a copy of this `YearMonth` with the specified number of months subtracted.
   * @param monthsToSubtract the months to subtract, may be negative
   * @return a `YearMonth` based on this year-month with the months subtracted, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public YearMonth minusMonths(long monthsToSubtract);

  /**
   * Queries this year-month using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have this year-month.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Calculates the amount of time until another year-month in terms of the specified unit.
   * @param endExclusive the end date, exclusive, which is converted to a `YearMonth`, not null
   * @param unit the unit to measure the amount in, not null
   * @return the amount of time between this year-month and the end year-month
   * @throws DateTimeException if the amount cannot be calculated, or the end temporal cannot be converted to a `YearMonth`
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long until(Temporal endExclusive, TemporalUnit unit);

  /**
   * Formats this year-month using the specified formatter.
   * @param formatter the formatter to use, not null
   * @return the formatted year-month string, not null
   * @throws DateTimeException if an error occurs during printing
   */
  public String format(DateTimeFormatter formatter);

  /**
   * Combines this year-month with a day-of-month to create a `LocalDate`.
   * @param dayOfMonth the day-of-month to use, from 1 to 31
   * @return the date formed from this year-month and the specified day, not null
   * @throws DateTimeException if the day is invalid for the year-month
   */
  public LocalDate atDay(int dayOfMonth);

  /**
   * Returns a `LocalDate` at the end of the month.
   * @return the last valid date of this year-month, not null
   */
  public LocalDate atEndOfMonth();

  /**
   * Compares this year-month to another year-month.
   * @param other the other year-month to compare to, not null
   * @return the comparator value, that is less than zero if this is before `other`, zero if they are equal, greater than zero if this is after `other`
   */
  public int compareTo(YearMonth other);

  /**
   * Checks if this year-month is after the specified year-month.
   * @param other the other year-month to compare to, not null
   * @return true if this is after the specified year-month
   */
  public boolean isAfter(YearMonth other);

  /**
   * Checks if this year-month is before the specified year-month.
   * @param other the other year-month to compare to, not null
   * @return true if this point is before the specified year-month
   */
  public boolean isBefore(YearMonth other);

  /**
   * Checks if this year-month is equal to another year-month.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other year-month
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this year-month.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this year-month as a `String`, such as `2007-12`.
   * @return a string representation of this year-month, not null
   */
  public String toString();
}
