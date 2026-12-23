import java.time.ZonedDateTime;

/**
 * A date-time with a time-zone in the ISO-8601 calendar system, such as `2007-12-03T10:15:30+01:00 Europe/Paris`.
 */
public class ZonedDateTime extends Temporal, ChronoZonedDateTime, Serializable {

  /**
   * Obtains the current date-time from the system clock in the default time-zone.
   * @return the current date-time using the system clock, not null
   */
  public static ZonedDateTime now();

  /**
   * Obtains the current date-time from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current date-time using the system clock, not null
   */
  public static ZonedDateTime now(ZoneId zone);

  /**
   * Obtains the current date-time from the specified clock.
   * @param clock the clock to use, not null
   * @return the current date-time, not null
   */
  public static ZonedDateTime now(Clock clock);

  /**
   * Obtains an instance of `ZonedDateTime` from a local date and time.
   * @param date the local date, not null
   * @param time the local time, not null
   * @param zone the time-zone, not null
   * @return the zoned date-time, not null
   */
  public static ZonedDateTime of(LocalDate date, LocalTime time, ZoneId zone);

  /**
   * Obtains an instance of `ZonedDateTime` from a local date-time.
   * @param localDateTime the local date-time, not null
   * @param zone the time-zone, not null
   * @return the zoned date-time, not null
   */
  public static ZonedDateTime of(LocalDateTime localDateTime, ZoneId zone);

  /**
   * Obtains an instance of `ZonedDateTime` from a year, month, day, hour, minute, second, nanosecond and time-zone.
   * @param year the year to represent, from MIN_YEAR to MAX_YEAR
   * @param month the month-of-year to represent, from 1 (January) to 12 (December)
   * @param dayOfMonth the day-of-month to represent, from 1 to 31
   * @param hour the hour-of-day to represent, from 0 to 23
   * @param minute the minute-of-hour to represent, from 0 to 59
   * @param second the second-of-minute to represent, from 0 to 59
   * @param nanoOfSecond the nano-of-second to represent, from 0 to 999,999,999
   * @param zone the time-zone, not null
   * @return the zoned date-time, not null
   * @throws DateTimeException if the value of any field is out of range, or if the day-of-month is invalid for the month-year
   */
  public static ZonedDateTime of(int year, int month, int dayOfMonth, int hour, int minute, int second, int nanoOfSecond, ZoneId zone);

  /**
   * Obtains an instance of `ZonedDateTime` from a local date-time using the preferred offset if possible.
   * @param localDateTime the local date-time, not null
   * @param zone the time-zone, not null
   * @param preferredOffset the zone offset, null if no preference
   * @return the zoned date-time, not null
   */
  public static ZonedDateTime ofLocal(LocalDateTime localDateTime, ZoneId zone, ZoneOffset preferredOffset);

  /**
   * Obtains an instance of `ZonedDateTime` from an `Instant`.
   * @param instant the instant to create the date-time from, not null
   * @param zone the time-zone, not null
   * @return the zoned date-time, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public static ZonedDateTime ofInstant(Instant instant, ZoneId zone);

  /**
   * Obtains an instance of `ZonedDateTime` from the instant formed by combining the local date-time and offset.
   * @param localDateTime the local date-time, not null
   * @param offset the zone offset, not null
   * @param zone the time-zone, not null
   * @return the zoned date-time, not null
   */
  public static ZonedDateTime ofInstant(LocalDateTime localDateTime, ZoneOffset offset, ZoneId zone);

  /**
   * Obtains an instance of `ZonedDateTime` strictly validating the combination of local date-time, offset and zone ID.
   * @param localDateTime the local date-time, not null
   * @param offset the zone offset, not null
   * @param zone the time-zone, not null
   * @return the zoned date-time, not null
   * @throws DateTimeException if the combination of arguments is invalid
   */
  public static ZonedDateTime ofStrict(LocalDateTime localDateTime, ZoneOffset offset, ZoneId zone);

  /**
   * Obtains an instance of `ZonedDateTime` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the zoned date-time, not null
   * @throws DateTimeException if unable to convert to an `ZonedDateTime`
   */
  public static ZonedDateTime from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `ZonedDateTime` from a text string such as `2007-12-03T10:15:30+01:00[Europe/Paris]`.
   * @param text the text to parse such as "2007-12-03T10:15:30+01:00[Europe/Paris]", not null
   * @return the parsed zoned date-time, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static ZonedDateTime parse(CharSequence text);

  /**
   * Obtains an instance of `ZonedDateTime` from a text string using a specific formatter.
   * @param text the text to parse, not null
   * @param formatter the formatter to use, not null
   * @return the parsed zoned date-time, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static ZonedDateTime parse(CharSequence text, DateTimeFormatter formatter);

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
   * Returns a copy of this date-time changing the zone offset to the earlier of the two valid offsets at a local time-line overlap.
   * @return a `ZonedDateTime` based on this date-time with the earlier offset, not null
   */
  public ZonedDateTime withEarlierOffsetAtOverlap();

  /**
   * Returns a copy of this date-time changing the zone offset to the later of the two valid offsets at a local time-line overlap.
   * @return a `ZonedDateTime` based on this date-time with the later offset, not null
   */
  public ZonedDateTime withLaterOffsetAtOverlap();

  /**
   * Gets the time-zone, such as 'Europe/Paris'.
   * @return the time-zone, not null
   */
  public ZoneId getZone();

  /**
   * Returns a copy of this date-time with a different time-zone, retaining the local date-time if possible.
   * @param zone the time-zone to change to, not null
   * @return a `ZonedDateTime` based on this date-time with the requested zone, not null
   */
  public ZonedDateTime withZoneSameLocal(ZoneId zone);

  /**
   * Returns a copy of this date-time with a different time-zone, retaining the instant.
   * @param zone the time-zone to change to, not null
   * @return a `ZonedDateTime` based on this date-time with the requested zone, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime withZoneSameInstant(ZoneId zone);

  /**
   * Returns a copy of this date-time with the zone ID set to the offset.
   * @return a `ZonedDateTime` with the zone ID set to the offset, not null
   */
  public ZonedDateTime withFixedOffsetZone();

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
   * @return a `ZonedDateTime` based on `this` with the adjustment made, not null
   * @throws DateTimeException if the adjustment cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ZonedDateTime with(TemporalAdjuster adjuster);

  /**
   * Returns a copy of this date-time with the specified field set to a new value.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return a `ZonedDateTime` based on `this` with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ZonedDateTime with(TemporalField field, long newValue);

  /**
   * Returns a copy of this `ZonedDateTime` with the year altered.
   * @param year the year to set in the result, from MIN_YEAR to MAX_YEAR
   * @return a `ZonedDateTime` based on this date-time with the requested year, not null
   * @throws DateTimeException if the year value is invalid
   */
  public ZonedDateTime withYear(int year);

  /**
   * Returns a copy of this `ZonedDateTime` with the month-of-year altered.
   * @param month the month-of-year to set in the result, from 1 (January) to 12 (December)
   * @return a `ZonedDateTime` based on this date-time with the requested month, not null
   * @throws DateTimeException if the month-of-year value is invalid
   */
  public ZonedDateTime withMonth(int month);

  /**
   * Returns a copy of this `ZonedDateTime` with the day-of-month altered.
   * @param dayOfMonth the day-of-month to set in the result, from 1 to 28-31
   * @return a `ZonedDateTime` based on this date-time with the requested day, not null
   * @throws DateTimeException if the day-of-month value is invalid, or if the day-of-month is invalid for the month-year
   */
  public ZonedDateTime withDayOfMonth(int dayOfMonth);

  /**
   * Returns a copy of this `ZonedDateTime` with the day-of-year altered.
   * @param dayOfYear the day-of-year to set in the result, from 1 to 365-366
   * @return a `ZonedDateTime` based on this date with the requested day, not null
   * @throws DateTimeException if the day-of-year value is invalid, or if the day-of-year is invalid for the year
   */
  public ZonedDateTime withDayOfYear(int dayOfYear);

  /**
   * Returns a copy of this `ZonedDateTime` with the hour-of-day altered.
   * @param hour the hour-of-day to set in the result, from 0 to 23
   * @return a `ZonedDateTime` based on this date-time with the requested hour, not null
   * @throws DateTimeException if the hour value is invalid
   */
  public ZonedDateTime withHour(int hour);

  /**
   * Returns a copy of this `ZonedDateTime` with the minute-of-hour altered.
   * @param minute the minute-of-hour to set in the result, from 0 to 59
   * @return a `ZonedDateTime` based on this date-time with the requested minute, not null
   * @throws DateTimeException if the minute value is invalid
   */
  public ZonedDateTime withMinute(int minute);

  /**
   * Returns a copy of this `ZonedDateTime` with the second-of-minute altered.
   * @param second the second-of-minute to set in the result, from 0 to 59
   * @return a `ZonedDateTime` based on this date-time with the requested second, not null
   * @throws DateTimeException if the second value is invalid
   */
  public ZonedDateTime withSecond(int second);

  /**
   * Returns a copy of this `ZonedDateTime` with the nano-of-second altered.
   * @param nanoOfSecond the nano-of-second to set in the result, from 0 to 999,999,999
   * @return a `ZonedDateTime` based on this date-time with the requested nanosecond, not null
   * @throws DateTimeException if the nano value is invalid
   */
  public ZonedDateTime withNano(int nanoOfSecond);

  /**
   * Returns a copy of this `ZonedDateTime` with the time truncated.
   * @param unit the unit to truncate to, not null
   * @return a `ZonedDateTime` based on this date-time with the time truncated, not null
   * @throws DateTimeException if unable to truncate
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   */
  public ZonedDateTime truncatedTo(TemporalUnit unit);

  /**
   * Returns a copy of this date-time with the specified amount added.
   * @param amountToAdd the amount to add, not null
   * @return a `ZonedDateTime` based on this date-time with the addition made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ZonedDateTime plus(TemporalAmount amountToAdd);

  /**
   * Returns a copy of this date-time with the specified amount added.
   * @param amountToAdd the amount of the unit to add to the result, may be negative
   * @param unit the unit of the amount to add, not null
   * @return a `ZonedDateTime` based on this date-time with the specified amount added, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ZonedDateTime plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of years added.
   * @param years the years to add, may be negative
   * @return a `ZonedDateTime` based on this date-time with the years added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime plusYears(long years);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of months added.
   * @param months the months to add, may be negative
   * @return a `ZonedDateTime` based on this date-time with the months added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime plusMonths(long months);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of weeks added.
   * @param weeks the weeks to add, may be negative
   * @return a `ZonedDateTime` based on this date-time with the weeks added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime plusWeeks(long weeks);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of days added.
   * @param days the days to add, may be negative
   * @return a `ZonedDateTime` based on this date-time with the days added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime plusDays(long days);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of hours added.
   * @param hours the hours to add, may be negative
   * @return a `ZonedDateTime` based on this date-time with the hours added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime plusHours(long hours);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of minutes added.
   * @param minutes the minutes to add, may be negative
   * @return a `ZonedDateTime` based on this date-time with the minutes added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime plusMinutes(long minutes);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of seconds added.
   * @param seconds the seconds to add, may be negative
   * @return a `ZonedDateTime` based on this date-time with the seconds added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime plusSeconds(long seconds);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of nanoseconds added.
   * @param nanos the nanos to add, may be negative
   * @return a `ZonedDateTime` based on this date-time with the nanoseconds added, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime plusNanos(long nanos);

  /**
   * Returns a copy of this date-time with the specified amount subtracted.
   * @param amountToSubtract the amount to subtract, not null
   * @return a `ZonedDateTime` based on this date-time with the subtraction made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ZonedDateTime minus(TemporalAmount amountToSubtract);

  /**
   * Returns a copy of this date-time with the specified amount subtracted.
   * @param amountToSubtract the amount of the unit to subtract from the result, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return a `ZonedDateTime` based on this date-time with the specified amount subtracted, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ZonedDateTime minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of years subtracted.
   * @param years the years to subtract, may be negative
   * @return a `ZonedDateTime` based on this date-time with the years subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime minusYears(long years);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of months subtracted.
   * @param months the months to subtract, may be negative
   * @return a `ZonedDateTime` based on this date-time with the months subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime minusMonths(long months);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of weeks subtracted.
   * @param weeks the weeks to subtract, may be negative
   * @return a `ZonedDateTime` based on this date-time with the weeks subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime minusWeeks(long weeks);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of days subtracted.
   * @param days the days to subtract, may be negative
   * @return a `ZonedDateTime` based on this date-time with the days subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime minusDays(long days);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of hours subtracted.
   * @param hours the hours to subtract, may be negative
   * @return a `ZonedDateTime` based on this date-time with the hours subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime minusHours(long hours);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of minutes subtracted.
   * @param minutes the minutes to subtract, may be negative
   * @return a `ZonedDateTime` based on this date-time with the minutes subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime minusMinutes(long minutes);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of seconds subtracted.
   * @param seconds the seconds to subtract, may be negative
   * @return a `ZonedDateTime` based on this date-time with the seconds subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime minusSeconds(long seconds);

  /**
   * Returns a copy of this `ZonedDateTime` with the specified number of nanoseconds subtracted.
   * @param nanos the nanos to subtract, may be negative
   * @return a `ZonedDateTime` based on this date-time with the nanoseconds subtracted, not null
   * @throws DateTimeException if the result exceeds the supported date range
   */
  public ZonedDateTime minusNanos(long nanos);

  /**
   * Queries this date-time using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Calculates the amount of time until another date-time in terms of the specified unit.
   * @param endExclusive the end date, exclusive, which is converted to a `ZonedDateTime`, not null
   * @param unit the unit to measure the amount in, not null
   * @return the amount of time between this date-time and the end date-time
   * @throws DateTimeException if the amount cannot be calculated, or the end temporal cannot be converted to a `ZonedDateTime`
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
   * Converts this date-time to an `OffsetDateTime`.
   * @return an offset date-time representing the same local date-time and offset, not null
   */
  public OffsetDateTime toOffsetDateTime();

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
   * Outputs this date-time as a `String`, such as `2007-12-03T10:15:30+01:00[Europe/Paris]`.
   * @return a string representation of this date-time, not null
   */
  public String toString();
}
