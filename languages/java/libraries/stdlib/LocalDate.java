import java.time.LocalDate;

/**
 * A date without a time-zone in the ISO-8601 calendar system, such as `2007-12-03`.
 */
public class LocalDate extends Temporal, TemporalAdjuster, ChronoLocalDate, Serializable {

  /**
   * The minimum supported `LocalDate`, '-999999999-01-01'.
   */
  public static final LocalDate MIN;

  /**
   * The maximum supported `LocalDate`, '+999999999-12-31'.
   */
  public static final LocalDate MAX;

  /**
   * The epoch year `LocalDate`, '1970-01-01'.
   */
  public static final LocalDate EPOCH;

  /**
   * Obtains the current date from the system clock in the default time-zone.
   * @return the current date using the system clock and default time-zone, not null
   */
  public static LocalDate now();

  /**
   * Obtains the current date from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current date using the system clock, not null
   */
  public static LocalDate now(ZoneId zone);

  /**
   * Obtains the current date from the specified clock.
   * @param clock the clock to use, not null
   * @return the current date, not null
   */
  public static LocalDate now(Clock clock);

  /**
   * Obtains an instance of `LocalDate` from a year, month and day.
   * @param year the year to represent, from MIN_YEAR to MAX_YEAR
   * @param month the month-of-year to represent, not null
   * @param dayOfMonth the day-of-month to represent, from 1 to 31
   * @return the local date, not null
   * @throws DateTimeException if the value of any field is out of range, or if the day-of-month is invalid for the month-year
   */
  public static LocalDate of(int year, Month month, int dayOfMonth);

  /**
   * Obtains an instance of `LocalDate` from a year, month and day.
   * @param year the year to represent, from MIN_YEAR to MAX_YEAR
   * @param month the month-of-year to represent, from 1 (January) to 12 (December)
   * @param dayOfMonth the day-of-month to represent, from 1 to 31
   * @return the local date, not null
   * @throws DateTimeException if the value of any field is out of range, or if the day-of-month is invalid for the month-year
   */
  public static LocalDate of(int year, int month, int dayOfMonth);

  /**
   * Obtains an instance of `LocalDate` from a year and day-of-year.
   * @param year the year to represent, from MIN_YEAR to MAX_YEAR
   * @param dayOfYear the day-of-year to represent, from 1 to 366
   * @return the local date, not null
   * @throws DateTimeException if the value of any field is out of range, or if the day-of-year is invalid for the year
   */
  public static LocalDate ofYearDay(int year, int dayOfYear);

  /**
   * Obtains an instance of `LocalDate` from an `Instant` and zone ID.
   * @param instant the instant to create the date from, not null
   * @param zone the time-zone, which may be an offset, not null
   * @return the local date, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public static LocalDate ofInstant(Instant instant, ZoneId zone);

  /**
   * Obtains an instance of `LocalDate` from the epoch day count.
   * @param epochDay the Epoch Day to convert, based on the epoch 1970-01-01
   * @return the local date, not null
   * @throws DateTimeException if the epoch day exceeds the supported date range
   */
  public static LocalDate ofEpochDay(long epochDay);

  /**
   * Obtains an instance of `LocalDate` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the local date, not null
   * @throws DateTimeException if unable to convert to a `LocalDate`
   */
  public static LocalDate from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `LocalDate` from a text string such as `2007-12-03`.
   * @param text the text to parse such as "2007-12-03", not null
   * @return the parsed local date, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static LocalDate parse(CharSequence text);

  /**
   * Obtains an instance of `LocalDate` from a text string using a specific formatter.
   * @param text the text to parse, not null
   * @param formatter the formatter to use, not null
   * @return the parsed local date, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static LocalDate parse(CharSequence text, DateTimeFormatter formatter);

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field is supported on this date, false if not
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
   * Gets the value of the specified field from this date as an `int`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field from this date as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

  /**
   * Gets the chronology of this date, which is the ISO calendar system.
   * @return the ISO chronology, not null
   */
  public IsoChronology getChronology();

  /**
   * Gets the era applicable at this date.
   * @return the IsoEra applicable at this date, not null
   */
  public IsoEra getEra();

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
   * Gets the day-of-month field.
   * @return the day-of-month, from 1 to 31
   */
  public int getDayOfMonth();

  /**
   * Gets the day-of-year field.
   * @return the day-of-year, from 1 to 365, or 366 in a leap year
   */
  public int getDayOfYear();

  /**
   * Gets the day-of-week field, which is an enum `DayOfWeek`.
   * @return the day-of-week, not null
   */
  public DayOfWeek getDayOfWeek();

  /**
   * Checks if the year is a leap year, according to the ISO proleptic calendar system rules.
   * @return true if the year is leap, false otherwise
   */
  public boolean isLeapYear();

  /**
   * Returns the length of the month represented by this date.
   * @return the length of the month in days
   */
  public int lengthOfMonth();

  /**
   * Returns the length of the year represented by this date.
   * @return 366 if the year is leap, 365 otherwise
   */
  public int lengthOfYear();

  /**
   * Returns an adjusted copy of this date.
   * @param adjuster the adjuster to use, not null
   * @return a `LocalDate` based on `this` with the adjustment made, not null
   * @throws DateTimeException if the adjustment cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalDate with(TemporalAdjuster adjuster);

  /**
   * Returns a copy of this date with the specified field set to a new value.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return a `LocalDate` based on `this` with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalDate with(TemporalField field, long newValue);

  /**
   * Returns a copy of this `LocalDate` with the year altered.
   * @param year the year to set in the result, from MIN_YEAR to MAX_YEAR
   * @return a `LocalDate` based on this date with the requested year, not null
   * @throws DateTimeException if the year value is invalid
   */
  public LocalDate withYear(int year);

  /**
   * Returns a copy of this `LocalDate` with the month-of-year altered.
   * @param month the month-of-year to set in the result, from 1 (January) to 12 (December)
   * @return a `LocalDate` based on this date with the requested month, not null
   * @throws DateTimeException if the month-of-year value is invalid
   */
  public LocalDate withMonth(int month);

  /**
   * Returns a copy of this `LocalDate` with the day-of-month altered.
   * @param dayOfMonth the day-of-month to set in the result, from 1 to 28-31
   * @return a `LocalDate` based on this date with the requested day, not null
   * @throws DateTimeException if the day-of-month value is invalid, or if the day-of-month is invalid for the month-year
   */
  public LocalDate withDayOfMonth(int dayOfMonth);

  /**
   * Returns a copy of this `LocalDate` with the day-of-year altered.
   * @param dayOfYear the day-of-year to set in the result, from 1 to 365-366
   * @return a `LocalDate` based on this date with the requested day, not null
   * @throws DateTimeException if the day-of-year value is invalid, or if the day-of-year is invalid for the year
   */
  public LocalDate withDayOfYear(int dayOfYear);

  /**
   * Returns a copy of this date with the specified amount added.
   * @param amountToAdd the amount to add, not null
   * @return a `LocalDate` based on this date with the addition made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalDate plus(TemporalAmount amountToAdd);

  /**
   * Returns a copy of this date with the specified amount added.
   * @param amountToAdd the amount of the unit to add to the result, may be negative
   * @param unit the unit of the amount to add, not null
   * @return a `LocalDate` based on this date with the specified amount added, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalDate plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns a copy of this `LocalDate` with the specified number of years added.
   * @param yearsToAdd the years to add, may be negative
   * @return a `LocalDate` based on this date with the years added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public LocalDate plusYears(long yearsToAdd);

  /**
   * Returns a copy of this `LocalDate` with the specified number of months added.
   * @param monthsToAdd the months to add, may be negative
   * @return a `LocalDate` based on this date with the months added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public LocalDate plusMonths(long monthsToAdd);

  /**
   * Returns a copy of this `LocalDate` with the specified number of weeks added.
   * @param weeksToAdd the weeks to add, may be negative
   * @return a `LocalDate` based on this date with the weeks added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public LocalDate plusWeeks(long weeksToAdd);

  /**
   * Returns a copy of this `LocalDate` with the specified number of days added.
   * @param daysToAdd the days to add, may be negative
   * @return a `LocalDate` based on this date with the days added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public LocalDate plusDays(long daysToAdd);

  /**
   * Returns a copy of this date with the specified amount subtracted.
   * @param amountToSubtract the amount to subtract, not null
   * @return a `LocalDate` based on this date with the subtraction made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalDate minus(TemporalAmount amountToSubtract);

  /**
   * Returns a copy of this date with the specified amount subtracted.
   * @param amountToSubtract the amount of the unit to subtract from the result, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return a `LocalDate` based on this date with the specified amount subtracted, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalDate minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Returns a copy of this `LocalDate` with the specified number of years subtracted.
   * @param yearsToSubtract the years to subtract, may be negative
   * @return a `LocalDate` based on this date with the years subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public LocalDate minusYears(long yearsToSubtract);

  /**
   * Returns a copy of this `LocalDate` with the specified number of months subtracted.
   * @param monthsToSubtract the months to subtract, may be negative
   * @return a `LocalDate` based on this date with the months subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public LocalDate minusMonths(long monthsToSubtract);

  /**
   * Returns a copy of this `LocalDate` with the specified number of weeks subtracted.
   * @param weeksToSubtract the weeks to subtract, may be negative
   * @return a `LocalDate` based on this date with the weeks subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public LocalDate minusWeeks(long weeksToSubtract);

  /**
   * Returns a copy of this `LocalDate` with the specified number of days subtracted.
   * @param daysToSubtract the days to subtract, may be negative
   * @return a `LocalDate` based on this date with the days subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public LocalDate minusDays(long daysToSubtract);

  /**
   * Queries this date using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have the same date as this object.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Calculates the amount of time until another date in terms of the specified unit.
   * @param endExclusive the end date, exclusive, which is converted to a `LocalDate`, not null
   * @param unit the unit to measure the amount in, not null
   * @return the amount of time between this date and the end date
   * @throws DateTimeException if the amount cannot be calculated, or the end temporal cannot be converted to a `LocalDate`
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long until(Temporal endExclusive, TemporalUnit unit);

  /**
   * Calculates the period between this date and another date as a `Period`.
   * @param endDateExclusive the end date, exclusive, which may be in any chronology, not null
   * @return the period between this date and the end date, not null
   */
  public Period until(ChronoLocalDate endDateExclusive);

  /**
   * Returns a sequential ordered stream of dates.
   * @param endExclusive the end date, exclusive, not null
   * @return a sequential `Stream` for the range of `LocalDate` values
   * @throws IllegalArgumentException if end date is before this date
   */
  public Stream<LocalDate> datesUntil(LocalDate endExclusive);

  /**
   * Returns a sequential ordered stream of dates by given incremental step.
   * @param endExclusive the end date, exclusive, not null
   * @param step the non-zero, non-negative `Period` which represents the step.
   * @return a sequential `Stream` for the range of `LocalDate` values
   * @throws IllegalArgumentException if step is zero, or `step.getDays()` and `step.toTotalMonths()` have opposite sign, or end date is before this date and step is positive, or end date is after this date and step is negative
   */
  public Stream<LocalDate> datesUntil(LocalDate endExclusive, Period step);

  /**
   * Formats this date using the specified formatter.
   * @param formatter the formatter to use, not null
   * @return the formatted date string, not null
   * @throws DateTimeException if an error occurs during printing
   */
  public String format(DateTimeFormatter formatter);

  /**
   * Combines this date with a time to create a `LocalDateTime`.
   * @param time the time to combine with, not null
   * @return the local date-time formed from this date and the specified time, not null
   */
  public LocalDateTime atTime(LocalTime time);

  /**
   * Combines this date with a time to create a `LocalDateTime`.
   * @param hour the hour-of-day to use, from 0 to 23
   * @param minute the minute-of-hour to use, from 0 to 59
   * @return the local date-time formed from this date and the specified time, not null
   * @throws DateTimeException if the value of any field is out of range
   */
  public LocalDateTime atTime(int hour, int minute);

  /**
   * Combines this date with a time to create a `LocalDateTime`.
   * @param hour the hour-of-day to use, from 0 to 23
   * @param minute the minute-of-hour to use, from 0 to 59
   * @param second the second-of-minute to represent, from 0 to 59
   * @return the local date-time formed from this date and the specified time, not null
   * @throws DateTimeException if the value of any field is out of range
   */
  public LocalDateTime atTime(int hour, int minute, int second);

  /**
   * Combines this date with a time to create a `LocalDateTime`.
   * @param hour the hour-of-day to use, from 0 to 23
   * @param minute the minute-of-hour to use, from 0 to 59
   * @param second the second-of-minute to represent, from 0 to 59
   * @param nanoOfSecond the nano-of-second to represent, from 0 to 999,999,999
   * @return the local date-time formed from this date and the specified time, not null
   * @throws DateTimeException if the value of any field is out of range
   */
  public LocalDateTime atTime(int hour, int minute, int second, int nanoOfSecond);

  /**
   * Combines this date with an offset time to create an `OffsetDateTime`.
   * @param time the time to combine with, not null
   * @return the offset date-time formed from this date and the specified time, not null
   */
  public OffsetDateTime atTime(OffsetTime time);

  /**
   * Combines this date with the time of midnight to create a `LocalDateTime` at the start of this date.
   * @return the local date-time of midnight at the start of this date, not null
   */
  public LocalDateTime atStartOfDay();

  /**
   * Returns a zoned date-time from this date at the earliest valid time according to the rules in the time-zone.
   * @param zone the zone ID to use, not null
   * @return the zoned date-time formed from this date and the earliest valid time for the zone, not null
   */
  public ZonedDateTime atStartOfDay(ZoneId zone);

  /**
   * Converts this date to the Epoch Day.
   * @return the Epoch Day equivalent to this date
   */
  public long toEpochDay();

  /**
   * Converts this `LocalDate` to the number of seconds since the epoch of 1970-01-01T00:00:00Z.
   * @param time the local time, not null
   * @param offset the zone offset, not null
   * @return the number of seconds since the epoch of 1970-01-01T00:00:00Z, may be negative
   */
  public long toEpochSecond(LocalTime time, ZoneOffset offset);

  /**
   * Compares this date to another date.
   * @param other the other date to compare to, not null
   * @return the comparator value, that is the comparison of this local date with the `other` local date and this chronology with the `other` chronology, in order, returning the first non-zero result, and otherwise returning zero
   */
  public int compareTo(ChronoLocalDate other);

  /**
   * Checks if this date is after the specified date.
   * @param other the other date to compare to, not null
   * @return true if this date is after the specified date
   */
  public boolean isAfter(ChronoLocalDate other);

  /**
   * Checks if this date is before the specified date.
   * @param other the other date to compare to, not null
   * @return true if this date is before the specified date
   */
  public boolean isBefore(ChronoLocalDate other);

  /**
   * Checks if this date is equal to the specified date.
   * @param other the other date to compare to, not null
   * @return true if this date is equal to the specified date
   */
  public boolean isEqual(ChronoLocalDate other);

  /**
   * Checks if this date is equal to another date.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other date
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this date.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this date as a `String`, such as `2007-12-03`.
   * @return a string representation of this date, not null
   */
  public String toString();
}
