import java.time.LocalTime;

/**
 * A time without a time-zone in the ISO-8601 calendar system, such as `10:15:30`.
 */
public class LocalTime extends Temporal, TemporalAdjuster, Comparable, Serializable {

  /**
   * The minimum supported `LocalTime`, '00:00'.
   */
  public static final LocalTime MIN;

  /**
   * The maximum supported `LocalTime`, '23:59:59.999999999'.
   */
  public static final LocalTime MAX;

  /**
   * The time of midnight at the start of the day, '00:00'.
   */
  public static final LocalTime MIDNIGHT;

  /**
   * The time of noon in the middle of the day, '12:00'.
   */
  public static final LocalTime NOON;

  /**
   * Obtains the current time from the system clock in the default time-zone.
   * @return the current time using the system clock and default time-zone, not null
   */
  public static LocalTime now();

  /**
   * Obtains the current time from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current time using the system clock, not null
   */
  public static LocalTime now(ZoneId zone);

  /**
   * Obtains the current time from the specified clock.
   * @param clock the clock to use, not null
   * @return the current time, not null
   */
  public static LocalTime now(Clock clock);

  /**
   * Obtains an instance of `LocalTime` from an hour and minute.
   * @param hour the hour-of-day to represent, from 0 to 23
   * @param minute the minute-of-hour to represent, from 0 to 59
   * @return the local time, not null
   * @throws DateTimeException if the value of any field is out of range
   */
  public static LocalTime of(int hour, int minute);

  /**
   * Obtains an instance of `LocalTime` from an hour, minute and second.
   * @param hour the hour-of-day to represent, from 0 to 23
   * @param minute the minute-of-hour to represent, from 0 to 59
   * @param second the second-of-minute to represent, from 0 to 59
   * @return the local time, not null
   * @throws DateTimeException if the value of any field is out of range
   */
  public static LocalTime of(int hour, int minute, int second);

  /**
   * Obtains an instance of `LocalTime` from an hour, minute, second and nanosecond.
   * @param hour the hour-of-day to represent, from 0 to 23
   * @param minute the minute-of-hour to represent, from 0 to 59
   * @param second the second-of-minute to represent, from 0 to 59
   * @param nanoOfSecond the nano-of-second to represent, from 0 to 999,999,999
   * @return the local time, not null
   * @throws DateTimeException if the value of any field is out of range
   */
  public static LocalTime of(int hour, int minute, int second, int nanoOfSecond);

  /**
   * Obtains an instance of `LocalTime` from an `Instant` and zone ID.
   * @param instant the instant to create the time from, not null
   * @param zone the time-zone, which may be an offset, not null
   * @return the local time, not null
   */
  public static LocalTime ofInstant(Instant instant, ZoneId zone);

  /**
   * Obtains an instance of `LocalTime` from a second-of-day value.
   * @param secondOfDay the second-of-day, from `0` to `24 * 60 * 60 - 1`
   * @return the local time, not null
   * @throws DateTimeException if the second-of-day value is invalid
   */
  public static LocalTime ofSecondOfDay(long secondOfDay);

  /**
   * Obtains an instance of `LocalTime` from a nanos-of-day value.
   * @param nanoOfDay the nano of day, from `0` to `24 * 60 * 60 * 1,000,000,000 - 1`
   * @return the local time, not null
   * @throws DateTimeException if the nanos of day value is invalid
   */
  public static LocalTime ofNanoOfDay(long nanoOfDay);

  /**
   * Obtains an instance of `LocalTime` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the local time, not null
   * @throws DateTimeException if unable to convert to a `LocalTime`
   */
  public static LocalTime from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `LocalTime` from a text string such as `10:15`.
   * @param text the text to parse such as "10:15:30", not null
   * @return the parsed local time, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static LocalTime parse(CharSequence text);

  /**
   * Obtains an instance of `LocalTime` from a text string using a specific formatter.
   * @param text the text to parse, not null
   * @param formatter the formatter to use, not null
   * @return the parsed local time, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static LocalTime parse(CharSequence text, DateTimeFormatter formatter);

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field is supported on this time, false if not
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
   * Gets the value of the specified field from this time as an `int`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field from this time as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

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
   * Returns an adjusted copy of this time.
   * @param adjuster the adjuster to use, not null
   * @return a `LocalTime` based on `this` with the adjustment made, not null
   * @throws DateTimeException if the adjustment cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalTime with(TemporalAdjuster adjuster);

  /**
   * Returns a copy of this time with the specified field set to a new value.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return a `LocalTime` based on `this` with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalTime with(TemporalField field, long newValue);

  /**
   * Returns a copy of this `LocalTime` with the hour-of-day altered.
   * @param hour the hour-of-day to set in the result, from 0 to 23
   * @return a `LocalTime` based on this time with the requested hour, not null
   * @throws DateTimeException if the hour value is invalid
   */
  public LocalTime withHour(int hour);

  /**
   * Returns a copy of this `LocalTime` with the minute-of-hour altered.
   * @param minute the minute-of-hour to set in the result, from 0 to 59
   * @return a `LocalTime` based on this time with the requested minute, not null
   * @throws DateTimeException if the minute value is invalid
   */
  public LocalTime withMinute(int minute);

  /**
   * Returns a copy of this `LocalTime` with the second-of-minute altered.
   * @param second the second-of-minute to set in the result, from 0 to 59
   * @return a `LocalTime` based on this time with the requested second, not null
   * @throws DateTimeException if the second value is invalid
   */
  public LocalTime withSecond(int second);

  /**
   * Returns a copy of this `LocalTime` with the nano-of-second altered.
   * @param nanoOfSecond the nano-of-second to set in the result, from 0 to 999,999,999
   * @return a `LocalTime` based on this time with the requested nanosecond, not null
   * @throws DateTimeException if the nanos value is invalid
   */
  public LocalTime withNano(int nanoOfSecond);

  /**
   * Returns a copy of this `LocalTime` with the time truncated.
   * @param unit the unit to truncate to, not null
   * @return a `LocalTime` based on this time with the time truncated, not null
   * @throws DateTimeException if unable to truncate
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   */
  public LocalTime truncatedTo(TemporalUnit unit);

  /**
   * Returns a copy of this time with the specified amount added.
   * @param amountToAdd the amount to add, not null
   * @return a `LocalTime` based on this time with the addition made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalTime plus(TemporalAmount amountToAdd);

  /**
   * Returns a copy of this time with the specified amount added.
   * @param amountToAdd the amount of the unit to add to the result, may be negative
   * @param unit the unit of the amount to add, not null
   * @return a `LocalTime` based on this time with the specified amount added, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalTime plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns a copy of this `LocalTime` with the specified number of hours added.
   * @param hoursToAdd the hours to add, may be negative
   * @return a `LocalTime` based on this time with the hours added, not null
   */
  public LocalTime plusHours(long hoursToAdd);

  /**
   * Returns a copy of this `LocalTime` with the specified number of minutes added.
   * @param minutesToAdd the minutes to add, may be negative
   * @return a `LocalTime` based on this time with the minutes added, not null
   */
  public LocalTime plusMinutes(long minutesToAdd);

  /**
   * Returns a copy of this `LocalTime` with the specified number of seconds added.
   * @param secondstoAdd the seconds to add, may be negative
   * @return a `LocalTime` based on this time with the seconds added, not null
   */
  public LocalTime plusSeconds(long secondstoAdd);

  /**
   * Returns a copy of this `LocalTime` with the specified number of nanoseconds added.
   * @param nanosToAdd the nanos to add, may be negative
   * @return a `LocalTime` based on this time with the nanoseconds added, not null
   */
  public LocalTime plusNanos(long nanosToAdd);

  /**
   * Returns a copy of this time with the specified amount subtracted.
   * @param amountToSubtract the amount to subtract, not null
   * @return a `LocalTime` based on this time with the subtraction made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalTime minus(TemporalAmount amountToSubtract);

  /**
   * Returns a copy of this time with the specified amount subtracted.
   * @param amountToSubtract the amount of the unit to subtract from the result, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return a `LocalTime` based on this time with the specified amount subtracted, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public LocalTime minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Returns a copy of this `LocalTime` with the specified number of hours subtracted.
   * @param hoursToSubtract the hours to subtract, may be negative
   * @return a `LocalTime` based on this time with the hours subtracted, not null
   */
  public LocalTime minusHours(long hoursToSubtract);

  /**
   * Returns a copy of this `LocalTime` with the specified number of minutes subtracted.
   * @param minutesToSubtract the minutes to subtract, may be negative
   * @return a `LocalTime` based on this time with the minutes subtracted, not null
   */
  public LocalTime minusMinutes(long minutesToSubtract);

  /**
   * Returns a copy of this `LocalTime` with the specified number of seconds subtracted.
   * @param secondsToSubtract the seconds to subtract, may be negative
   * @return a `LocalTime` based on this time with the seconds subtracted, not null
   */
  public LocalTime minusSeconds(long secondsToSubtract);

  /**
   * Returns a copy of this `LocalTime` with the specified number of nanoseconds subtracted.
   * @param nanosToSubtract the nanos to subtract, may be negative
   * @return a `LocalTime` based on this time with the nanoseconds subtracted, not null
   */
  public LocalTime minusNanos(long nanosToSubtract);

  /**
   * Queries this time using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have the same time as this object.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Calculates the amount of time until another time in terms of the specified unit.
   * @param endExclusive the end time, exclusive, which is converted to a `LocalTime`, not null
   * @param unit the unit to measure the amount in, not null
   * @return the amount of time between this time and the end time
   * @throws DateTimeException if the amount cannot be calculated, or the end temporal cannot be converted to a `LocalTime`
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long until(Temporal endExclusive, TemporalUnit unit);

  /**
   * Formats this time using the specified formatter.
   * @param formatter the formatter to use, not null
   * @return the formatted time string, not null
   * @throws DateTimeException if an error occurs during printing
   */
  public String format(DateTimeFormatter formatter);

  /**
   * Combines this time with a date to create a `LocalDateTime`.
   * @param date the date to combine with, not null
   * @return the local date-time formed from this time and the specified date, not null
   */
  public LocalDateTime atDate(LocalDate date);

  /**
   * Combines this time with an offset to create an `OffsetTime`.
   * @param offset the offset to combine with, not null
   * @return the offset time formed from this time and the specified offset, not null
   */
  public OffsetTime atOffset(ZoneOffset offset);

  /**
   * Extracts the time as seconds of day, from `0` to `24 * 60 * 60 - 1`.
   * @return the second-of-day equivalent to this time
   */
  public int toSecondOfDay();

  /**
   * Extracts the time as nanos of day, from `0` to `24 * 60 * 60 * 1,000,000,000 - 1`.
   * @return the nano of day equivalent to this time
   */
  public long toNanoOfDay();

  /**
   * Converts this `LocalTime` to the number of seconds since the epoch of 1970-01-01T00:00:00Z.
   * @param date the local date, not null
   * @param offset the zone offset, not null
   * @return the number of seconds since the epoch of 1970-01-01T00:00:00Z, may be negative
   */
  public long toEpochSecond(LocalDate date, ZoneOffset offset);

  /**
   * Compares this time to another time.
   * @param other the other time to compare to, not null
   * @return the comparator value, that is less than zero if this is before `other`, zero if they are equal, or greater than zero if this is after `other`
   */
  public int compareTo(LocalTime other);

  /**
   * Checks if this time is after the specified time.
   * @param other the other time to compare to, not null
   * @return true if this is after the specified time
   */
  public boolean isAfter(LocalTime other);

  /**
   * Checks if this time is before the specified time.
   * @param other the other time to compare to, not null
   * @return true if this point is before the specified time
   */
  public boolean isBefore(LocalTime other);

  /**
   * Checks if this time is equal to another time.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other time
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this time.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this time as a `String`, such as `10:15`.
   * @return a string representation of this time, not null
   */
  public String toString();
}
