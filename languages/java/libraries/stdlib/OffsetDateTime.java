import java.time.OffsetDateTime;

/**
 * A date-time with an offset from UTC/Greenwich in the ISO-8601 calendar system, such as `2007-12-03T10:15:30+01:00`.
 */
public class OffsetDateTime extends Temporal, TemporalAdjuster, Comparable, Serializable {

  /**
   * The minimum supported `OffsetDateTime`, '-999999999-01-01T00:00:00+18:00'.
   */
  public static final OffsetDateTime MIN;

  /**
   * The maximum supported `OffsetDateTime`, '+999999999-12-31T23:59:59.999999999-18:00'.
   */
  public static final OffsetDateTime MAX;

  /**
   * Gets a comparator that compares two `OffsetDateTime` instances based solely on the instant.
   * @return a comparator that compares in time-line order
   */
  public static Comparator<OffsetDateTime> timeLineOrder();

  /**
   * Obtains the current date-time from the system clock in the default time-zone.
   * @return the current date-time using the system clock, not null
   */
  public static OffsetDateTime now();

  /**
   * Obtains the current date-time from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current date-time using the system clock, not null
   */
  public static OffsetDateTime now(ZoneId zone);

  /**
   * Obtains the current date-time from the specified clock.
   * @param clock the clock to use, not null
   * @return the current date-time, not null
   */
  public static OffsetDateTime now(Clock clock);

  /**
   * Obtains an instance of `OffsetDateTime` from a date, time and offset.
   * @param date the local date, not null
   * @param time the local time, not null
   * @param offset the zone offset, not null
   * @return the offset date-time, not null
   */
  public static OffsetDateTime of(LocalDate date, LocalTime time, ZoneOffset offset);

  /**
   * Obtains an instance of `OffsetDateTime` from a date-time and offset.
   * @param dateTime the local date-time, not null
   * @param offset the zone offset, not null
   * @return the offset date-time, not null
   */
  public static OffsetDateTime of(LocalDateTime dateTime, ZoneOffset offset);

  /**
   * Obtains an instance of `OffsetDateTime` from a year, month, day, hour, minute, second, nanosecond and offset.
   * @param year the year to represent, from MIN_YEAR to MAX_YEAR
   * @param month the month-of-year to represent, from 1 (January) to 12 (December)
   * @param dayOfMonth the day-of-month to represent, from 1 to 31
   * @param hour the hour-of-day to represent, from 0 to 23
   * @param minute the minute-of-hour to represent, from 0 to 59
   * @param second the second-of-minute to represent, from 0 to 59
   * @param nanoOfSecond the nano-of-second to represent, from 0 to 999,999,999
   * @param offset the zone offset, not null
   * @return the offset date-time, not null
   * @throws DateTimeException if the value of any field is out of range, or if the day-of-month is invalid for the month-year
   */
  public static OffsetDateTime of(int year, int month, int dayOfMonth, int hour, int minute, int second, int nanoOfSecond, ZoneOffset offset);

  /**
   * Obtains an instance of `OffsetDateTime` from an `Instant` and zone ID.
   * @param instant the instant to create the date-time from, not null
   * @param zone the time-zone, which may be an offset, not null
   * @return the offset date-time, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public static OffsetDateTime ofInstant(Instant instant, ZoneId zone);

  /**
   * Obtains an instance of `OffsetDateTime` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the offset date-time, not null
   * @throws DateTimeException if unable to convert to an `OffsetDateTime`
   */
  public static OffsetDateTime from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `OffsetDateTime` from a text string such as `2007-12-03T10:15:30+01:00`.
   * @param text the text to parse such as "2007-12-03T10:15:30+01:00", not null
   * @return the parsed offset date-time, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static OffsetDateTime parse(CharSequence text);

  /**
   * Obtains an instance of `OffsetDateTime` from a text string using a specific formatter.
   * @param text the text to parse, not null
   * @param formatter the formatter to use, not null
   * @return the parsed offset date-time, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static OffsetDateTime parse(CharSequence text, DateTimeFormatter formatter);

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field is supported on this date-time, false if not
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
   * Gets the value of the specified field from this date-time as an `int`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field from this date-time as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

  /**
   * Gets the zone offset, such as '+01:00'.
   * @return the zone offset, not null
   */
  public ZoneOffset getOffset();

  /**
   * Returns a copy of this `OffsetDateTime` with the specified offset ensuring that the result has the same local date-time.
   * @param offset the zone offset to change to, not null
   * @return an `OffsetDateTime` based on this date-time with the requested offset, not null
   */
  public OffsetDateTime withOffsetSameLocal(ZoneOffset offset);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified offset ensuring that the result is at the same instant.
   * @param offset the zone offset to change to, not null
   * @return an `OffsetDateTime` based on this date-time with the requested offset, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime withOffsetSameInstant(ZoneOffset offset);

  /**
   * Gets the `LocalDateTime` part of this date-time.
   * @return the local date-time part of this date-time, not null
   */
  public LocalDateTime toLocalDateTime();

  /**
   * Gets the `LocalDate` part of this date-time.
   * @return the date part of this date-time, not null
   */
  public LocalDate toLocalDate();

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
   * Gets the `LocalTime` part of this date-time.
   * @return the time part of this date-time, not null
   */
  public LocalTime toLocalTime();

  /**
   * Gets the hour-of-day field.
   * @return the hour-of-day, from 0 to 23
   */
  public int getHour();

  /**
   * Gets the minute-of-hour field.
   * @return the minute-of-hour, from 0 to 59
   */
  public int getMinute();

  /**
   * Gets the second-of-minute field.
   * @return the second-of-minute, from 0 to 59
   */
  public int getSecond();

  /**
   * Gets the nano-of-second field.
   * @return the nano-of-second, from 0 to 999,999,999
   */
  public int getNano();

  /**
   * Returns an adjusted copy of this date-time.
   * @param adjuster the adjuster to use, not null
   * @return an `OffsetDateTime` based on `this` with the adjustment made, not null
   * @throws DateTimeException if the adjustment cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetDateTime with(TemporalAdjuster adjuster);

  /**
   * Returns a copy of this date-time with the specified field set to a new value.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return an `OffsetDateTime` based on `this` with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetDateTime with(TemporalField field, long newValue);

  /**
   * Returns a copy of this `OffsetDateTime` with the year altered.
   * @param year the year to set in the result, from MIN_YEAR to MAX_YEAR
   * @return an `OffsetDateTime` based on this date-time with the requested year, not null
   * @throws DateTimeException if the year value is invalid
   */
  public OffsetDateTime withYear(int year);

  /**
   * Returns a copy of this `OffsetDateTime` with the month-of-year altered.
   * @param month the month-of-year to set in the result, from 1 (January) to 12 (December)
   * @return an `OffsetDateTime` based on this date-time with the requested month, not null
   * @throws DateTimeException if the month-of-year value is invalid
   */
  public OffsetDateTime withMonth(int month);

  /**
   * Returns a copy of this `OffsetDateTime` with the day-of-month altered.
   * @param dayOfMonth the day-of-month to set in the result, from 1 to 28-31
   * @return an `OffsetDateTime` based on this date-time with the requested day, not null
   * @throws DateTimeException if the day-of-month value is invalid, or if the day-of-month is invalid for the month-year
   */
  public OffsetDateTime withDayOfMonth(int dayOfMonth);

  /**
   * Returns a copy of this `OffsetDateTime` with the day-of-year altered.
   * @param dayOfYear the day-of-year to set in the result, from 1 to 365-366
   * @return an `OffsetDateTime` based on this date with the requested day, not null
   * @throws DateTimeException if the day-of-year value is invalid, or if the day-of-year is invalid for the year
   */
  public OffsetDateTime withDayOfYear(int dayOfYear);

  /**
   * Returns a copy of this `OffsetDateTime` with the hour-of-day altered.
   * @param hour the hour-of-day to set in the result, from 0 to 23
   * @return an `OffsetDateTime` based on this date-time with the requested hour, not null
   * @throws DateTimeException if the hour value is invalid
   */
  public OffsetDateTime withHour(int hour);

  /**
   * Returns a copy of this `OffsetDateTime` with the minute-of-hour altered.
   * @param minute the minute-of-hour to set in the result, from 0 to 59
   * @return an `OffsetDateTime` based on this date-time with the requested minute, not null
   * @throws DateTimeException if the minute value is invalid
   */
  public OffsetDateTime withMinute(int minute);

  /**
   * Returns a copy of this `OffsetDateTime` with the second-of-minute altered.
   * @param second the second-of-minute to set in the result, from 0 to 59
   * @return an `OffsetDateTime` based on this date-time with the requested second, not null
   * @throws DateTimeException if the second value is invalid
   */
  public OffsetDateTime withSecond(int second);

  /**
   * Returns a copy of this `OffsetDateTime` with the nano-of-second altered.
   * @param nanoOfSecond the nano-of-second to set in the result, from 0 to 999,999,999
   * @return an `OffsetDateTime` based on this date-time with the requested nanosecond, not null
   * @throws DateTimeException if the nano value is invalid
   */
  public OffsetDateTime withNano(int nanoOfSecond);

  /**
   * Returns a copy of this `OffsetDateTime` with the time truncated.
   * @param unit the unit to truncate to, not null
   * @return an `OffsetDateTime` based on this date-time with the time truncated, not null
   * @throws DateTimeException if unable to truncate
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   */
  public OffsetDateTime truncatedTo(TemporalUnit unit);

  /**
   * Returns a copy of this date-time with the specified amount added.
   * @param amountToAdd the amount to add, not null
   * @return an `OffsetDateTime` based on this date-time with the addition made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetDateTime plus(TemporalAmount amountToAdd);

  /**
   * Returns a copy of this date-time with the specified amount added.
   * @param amountToAdd the amount of the unit to add to the result, may be negative
   * @param unit the unit of the amount to add, not null
   * @return an `OffsetDateTime` based on this date-time with the specified amount added, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetDateTime plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of years added.
   * @param years the years to add, may be negative
   * @return an `OffsetDateTime` based on this date-time with the years added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime plusYears(long years);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of months added.
   * @param months the months to add, may be negative
   * @return an `OffsetDateTime` based on this date-time with the months added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime plusMonths(long months);

  /**
   * Returns a copy of this OffsetDateTime with the specified number of weeks added.
   * @param weeks the weeks to add, may be negative
   * @return an `OffsetDateTime` based on this date-time with the weeks added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime plusWeeks(long weeks);

  /**
   * Returns a copy of this OffsetDateTime with the specified number of days added.
   * @param days the days to add, may be negative
   * @return an `OffsetDateTime` based on this date-time with the days added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime plusDays(long days);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of hours added.
   * @param hours the hours to add, may be negative
   * @return an `OffsetDateTime` based on this date-time with the hours added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime plusHours(long hours);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of minutes added.
   * @param minutes the minutes to add, may be negative
   * @return an `OffsetDateTime` based on this date-time with the minutes added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime plusMinutes(long minutes);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of seconds added.
   * @param seconds the seconds to add, may be negative
   * @return an `OffsetDateTime` based on this date-time with the seconds added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime plusSeconds(long seconds);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of nanoseconds added.
   * @param nanos the nanos to add, may be negative
   * @return an `OffsetDateTime` based on this date-time with the nanoseconds added, not null
   * @throws DateTimeException if the unit cannot be added to this type
   */
  public OffsetDateTime plusNanos(long nanos);

  /**
   * Returns a copy of this date-time with the specified amount subtracted.
   * @param amountToSubtract the amount to subtract, not null
   * @return an `OffsetDateTime` based on this date-time with the subtraction made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetDateTime minus(TemporalAmount amountToSubtract);

  /**
   * Returns a copy of this date-time with the specified amount subtracted.
   * @param amountToSubtract the amount of the unit to subtract from the result, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return an `OffsetDateTime` based on this date-time with the specified amount subtracted, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetDateTime minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of years subtracted.
   * @param years the years to subtract, may be negative
   * @return an `OffsetDateTime` based on this date-time with the years subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime minusYears(long years);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of months subtracted.
   * @param months the months to subtract, may be negative
   * @return an `OffsetDateTime` based on this date-time with the months subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime minusMonths(long months);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of weeks subtracted.
   * @param weeks the weeks to subtract, may be negative
   * @return an `OffsetDateTime` based on this date-time with the weeks subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime minusWeeks(long weeks);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of days subtracted.
   * @param days the days to subtract, may be negative
   * @return an `OffsetDateTime` based on this date-time with the days subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime minusDays(long days);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of hours subtracted.
   * @param hours the hours to subtract, may be negative
   * @return an `OffsetDateTime` based on this date-time with the hours subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime minusHours(long hours);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of minutes subtracted.
   * @param minutes the minutes to subtract, may be negative
   * @return an `OffsetDateTime` based on this date-time with the minutes subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime minusMinutes(long minutes);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of seconds subtracted.
   * @param seconds the seconds to subtract, may be negative
   * @return an `OffsetDateTime` based on this date-time with the seconds subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime minusSeconds(long seconds);

  /**
   * Returns a copy of this `OffsetDateTime` with the specified number of nanoseconds subtracted.
   * @param nanos the nanos to subtract, may be negative
   * @return an `OffsetDateTime` based on this date-time with the nanoseconds subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public OffsetDateTime minusNanos(long nanos);

  /**
   * Queries this date-time using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have the same offset, date and time as this object.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Calculates the amount of time until another date-time in terms of the specified unit.
   * @param endExclusive the end date, exclusive, which is converted to an `OffsetDateTime`, not null
   * @param unit the unit to measure the amount in, not null
   * @return the amount of time between this date-time and the end date-time
   * @throws DateTimeException if the amount cannot be calculated, or the end temporal cannot be converted to an `OffsetDateTime`
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long until(Temporal endExclusive, TemporalUnit unit);

  /**
   * Formats this date-time using the specified formatter.
   * @param formatter the formatter to use, not null
   * @return the formatted date-time string, not null
   * @throws DateTimeException if an error occurs during printing
   */
  public String format(DateTimeFormatter formatter);

  /**
   * Combines this date-time with a time-zone to create a `ZonedDateTime` ensuring that the result has the same instant.
   * @param zone the time-zone to use, not null
   * @return the zoned date-time formed from this date-time, not null
   */
  public ZonedDateTime atZoneSameInstant(ZoneId zone);

  /**
   * Combines this date-time with a time-zone to create a `ZonedDateTime` trying to keep the same local date and time.
   * @param zone the time-zone to use, not null
   * @return the zoned date-time formed from this date and the earliest valid time for the zone, not null
   */
  public ZonedDateTime atZoneSimilarLocal(ZoneId zone);

  /**
   * Converts this date-time to an `OffsetTime`.
   * @return an OffsetTime representing the time and offset, not null
   */
  public OffsetTime toOffsetTime();

  /**
   * Converts this date-time to a `ZonedDateTime` using the offset as the zone ID.
   * @return a zoned date-time representing the same local date-time and offset, not null
   */
  public ZonedDateTime toZonedDateTime();

  /**
   * Converts this date-time to an `Instant`.
   * @return an `Instant` representing the same instant, not null
   */
  public Instant toInstant();

  /**
   * Converts this date-time to the number of seconds from the epoch of 1970-01-01T00:00:00Z.
   * @return the number of seconds from the epoch of 1970-01-01T00:00:00Z
   */
  public long toEpochSecond();

  /**
   * Compares this date-time to another date-time.
   * @param other the other date-time to compare to, not null
   * @return the comparator value, that is the comparison with the `other`'s instant, if they are not equal; and if equal to the `other`'s instant, the comparison of the `other`'s local date-time
   */
  public int compareTo(OffsetDateTime other);

  /**
   * Checks if the instant of this date-time is after that of the specified date-time.
   * @param other the other date-time to compare to, not null
   * @return true if this is after the instant of the specified date-time
   */
  public boolean isAfter(OffsetDateTime other);

  /**
   * Checks if the instant of this date-time is before that of the specified date-time.
   * @param other the other date-time to compare to, not null
   * @return true if this is before the instant of the specified date-time
   */
  public boolean isBefore(OffsetDateTime other);

  /**
   * Checks if the instant of this date-time is equal to that of the specified date-time.
   * @param other the other date-time to compare to, not null
   * @return true if the instant equals the instant of the specified date-time
   */
  public boolean isEqual(OffsetDateTime other);

  /**
   * Checks if this date-time is equal to another date-time.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other date-time
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this date-time.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this date-time as a `String`, such as `2007-12-03T10:15:30+01:00`.
   * @return a string representation of this date-time, not null
   */
  public String toString();
}
