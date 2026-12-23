import java.time.OffsetTime;

/**
 * A time with an offset from UTC/Greenwich in the ISO-8601 calendar system, such as `10:15:30+01:00`.
 */
public class OffsetTime extends Temporal, TemporalAdjuster, Comparable, Serializable {

  /**
   * The minimum supported `OffsetTime`, '00:00:00+18:00'.
   */
  public static final OffsetTime MIN;

  /**
   * The maximum supported `OffsetTime`, '23:59:59.999999999-18:00'.
   */
  public static final OffsetTime MAX;

  /**
   * Obtains the current time from the system clock in the default time-zone.
   * @return the current time using the system clock and default time-zone, not null
   */
  public static OffsetTime now();

  /**
   * Obtains the current time from the system clock in the specified time-zone.
   * @param zone the zone ID to use, not null
   * @return the current time using the system clock, not null
   */
  public static OffsetTime now(ZoneId zone);

  /**
   * Obtains the current time from the specified clock.
   * @param clock the clock to use, not null
   * @return the current time, not null
   */
  public static OffsetTime now(Clock clock);

  /**
   * Obtains an instance of `OffsetTime` from a local time and an offset.
   * @param time the local time, not null
   * @param offset the zone offset, not null
   * @return the offset time, not null
   */
  public static OffsetTime of(LocalTime time, ZoneOffset offset);

  /**
   * Obtains an instance of `OffsetTime` from an hour, minute, second and nanosecond.
   * @param hour the hour-of-day to represent, from 0 to 23
   * @param minute the minute-of-hour to represent, from 0 to 59
   * @param second the second-of-minute to represent, from 0 to 59
   * @param nanoOfSecond the nano-of-second to represent, from 0 to 999,999,999
   * @param offset the zone offset, not null
   * @return the offset time, not null
   * @throws DateTimeException if the value of any field is out of range
   */
  public static OffsetTime of(int hour, int minute, int second, int nanoOfSecond, ZoneOffset offset);

  /**
   * Obtains an instance of `OffsetTime` from an `Instant` and zone ID.
   * @param instant the instant to create the time from, not null
   * @param zone the time-zone, which may be an offset, not null
   * @return the offset time, not null
   */
  public static OffsetTime ofInstant(Instant instant, ZoneId zone);

  /**
   * Obtains an instance of `OffsetTime` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the offset time, not null
   * @throws DateTimeException if unable to convert to an `OffsetTime`
   */
  public static OffsetTime from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `OffsetTime` from a text string such as `10:15:30+01:00`.
   * @param text the text to parse such as "10:15:30+01:00", not null
   * @return the parsed local time, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static OffsetTime parse(CharSequence text);

  /**
   * Obtains an instance of `OffsetTime` from a text string using a specific formatter.
   * @param text the text to parse, not null
   * @param formatter the formatter to use, not null
   * @return the parsed offset time, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static OffsetTime parse(CharSequence text, DateTimeFormatter formatter);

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
   * Gets the zone offset, such as '+01:00'.
   * @return the zone offset, not null
   */
  public ZoneOffset getOffset();

  /**
   * Returns a copy of this `OffsetTime` with the specified offset ensuring that the result has the same local time.
   * @param offset the zone offset to change to, not null
   * @return an `OffsetTime` based on this time with the requested offset, not null
   */
  public OffsetTime withOffsetSameLocal(ZoneOffset offset);

  /**
   * Returns a copy of this `OffsetTime` with the specified offset ensuring that the result is at the same instant on an implied day.
   * @param offset the zone offset to change to, not null
   * @return an `OffsetTime` based on this time with the requested offset, not null
   */
  public OffsetTime withOffsetSameInstant(ZoneOffset offset);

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
   * Returns an adjusted copy of this time.
   * @param adjuster the adjuster to use, not null
   * @return an `OffsetTime` based on `this` with the adjustment made, not null
   * @throws DateTimeException if the adjustment cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetTime with(TemporalAdjuster adjuster);

  /**
   * Returns a copy of this time with the specified field set to a new value.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return an `OffsetTime` based on `this` with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetTime with(TemporalField field, long newValue);

  /**
   * Returns a copy of this `OffsetTime` with the hour-of-day altered.
   * @param hour the hour-of-day to set in the result, from 0 to 23
   * @return an `OffsetTime` based on this time with the requested hour, not null
   * @throws DateTimeException if the hour value is invalid
   */
  public OffsetTime withHour(int hour);

  /**
   * Returns a copy of this `OffsetTime` with the minute-of-hour altered.
   * @param minute the minute-of-hour to set in the result, from 0 to 59
   * @return an `OffsetTime` based on this time with the requested minute, not null
   * @throws DateTimeException if the minute value is invalid
   */
  public OffsetTime withMinute(int minute);

  /**
   * Returns a copy of this `OffsetTime` with the second-of-minute altered.
   * @param second the second-of-minute to set in the result, from 0 to 59
   * @return an `OffsetTime` based on this time with the requested second, not null
   * @throws DateTimeException if the second value is invalid
   */
  public OffsetTime withSecond(int second);

  /**
   * Returns a copy of this `OffsetTime` with the nano-of-second altered.
   * @param nanoOfSecond the nano-of-second to set in the result, from 0 to 999,999,999
   * @return an `OffsetTime` based on this time with the requested nanosecond, not null
   * @throws DateTimeException if the nanos value is invalid
   */
  public OffsetTime withNano(int nanoOfSecond);

  /**
   * Returns a copy of this `OffsetTime` with the time truncated.
   * @param unit the unit to truncate to, not null
   * @return an `OffsetTime` based on this time with the time truncated, not null
   * @throws DateTimeException if unable to truncate
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   */
  public OffsetTime truncatedTo(TemporalUnit unit);

  /**
   * Returns a copy of this time with the specified amount added.
   * @param amountToAdd the amount to add, not null
   * @return an `OffsetTime` based on this time with the addition made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetTime plus(TemporalAmount amountToAdd);

  /**
   * Returns a copy of this time with the specified amount added.
   * @param amountToAdd the amount of the unit to add to the result, may be negative
   * @param unit the unit of the amount to add, not null
   * @return an `OffsetTime` based on this time with the specified amount added, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetTime plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns a copy of this `OffsetTime` with the specified number of hours added.
   * @param hours the hours to add, may be negative
   * @return an `OffsetTime` based on this time with the hours added, not null
   */
  public OffsetTime plusHours(long hours);

  /**
   * Returns a copy of this `OffsetTime` with the specified number of minutes added.
   * @param minutes the minutes to add, may be negative
   * @return an `OffsetTime` based on this time with the minutes added, not null
   */
  public OffsetTime plusMinutes(long minutes);

  /**
   * Returns a copy of this `OffsetTime` with the specified number of seconds added.
   * @param seconds the seconds to add, may be negative
   * @return an `OffsetTime` based on this time with the seconds added, not null
   */
  public OffsetTime plusSeconds(long seconds);

  /**
   * Returns a copy of this `OffsetTime` with the specified number of nanoseconds added.
   * @param nanos the nanos to add, may be negative
   * @return an `OffsetTime` based on this time with the nanoseconds added, not null
   */
  public OffsetTime plusNanos(long nanos);

  /**
   * Returns a copy of this time with the specified amount subtracted.
   * @param amountToSubtract the amount to subtract, not null
   * @return an `OffsetTime` based on this time with the subtraction made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetTime minus(TemporalAmount amountToSubtract);

  /**
   * Returns a copy of this time with the specified amount subtracted.
   * @param amountToSubtract the amount of the unit to subtract from the result, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return an `OffsetTime` based on this time with the specified amount subtracted, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public OffsetTime minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Returns a copy of this `OffsetTime` with the specified number of hours subtracted.
   * @param hours the hours to subtract, may be negative
   * @return an `OffsetTime` based on this time with the hours subtracted, not null
   */
  public OffsetTime minusHours(long hours);

  /**
   * Returns a copy of this `OffsetTime` with the specified number of minutes subtracted.
   * @param minutes the minutes to subtract, may be negative
   * @return an `OffsetTime` based on this time with the minutes subtracted, not null
   */
  public OffsetTime minusMinutes(long minutes);

  /**
   * Returns a copy of this `OffsetTime` with the specified number of seconds subtracted.
   * @param seconds the seconds to subtract, may be negative
   * @return an `OffsetTime` based on this time with the seconds subtracted, not null
   */
  public OffsetTime minusSeconds(long seconds);

  /**
   * Returns a copy of this `OffsetTime` with the specified number of nanoseconds subtracted.
   * @param nanos the nanos to subtract, may be negative
   * @return an `OffsetTime` based on this time with the nanoseconds subtracted, not null
   */
  public OffsetTime minusNanos(long nanos);

  /**
   * Queries this time using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have the same offset and time as this object.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Calculates the amount of time until another time in terms of the specified unit.
   * @param endExclusive the end time, exclusive, which is converted to an `OffsetTime`, not null
   * @param unit the unit to measure the amount in, not null
   * @return the amount of time between this time and the end time
   * @throws DateTimeException if the amount cannot be calculated, or the end temporal cannot be converted to an `OffsetTime`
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
   * Combines this time with a date to create an `OffsetDateTime`.
   * @param date the date to combine with, not null
   * @return the offset date-time formed from this time and the specified date, not null
   */
  public OffsetDateTime atDate(LocalDate date);

  /**
   * Converts this `OffsetTime` to the number of seconds since the epoch of 1970-01-01T00:00:00Z.
   * @param date the localdate, not null
   * @return the number of seconds since the epoch of 1970-01-01T00:00:00Z, may be negative
   */
  public long toEpochSecond(LocalDate date);

  /**
   * Compares this `OffsetTime` to another time.
   * @param other the other time to compare to, not null
   * @return the comparator value, that is the comparison of the UTC equivalent `other` instant, if they are not equal, and if the UTC equivalent `other` instant is equal, the comparison of this local time with `other` local time
   */
  public int compareTo(OffsetTime other);

  /**
   * Checks if the instant of this `OffsetTime` is after that of the specified time applying both times to a common date.
   * @param other the other time to compare to, not null
   * @return true if this is after the instant of the specified time
   */
  public boolean isAfter(OffsetTime other);

  /**
   * Checks if the instant of this `OffsetTime` is before that of the specified time applying both times to a common date.
   * @param other the other time to compare to, not null
   * @return true if this is before the instant of the specified time
   */
  public boolean isBefore(OffsetTime other);

  /**
   * Checks if the instant of this `OffsetTime` is equal to that of the specified time applying both times to a common date.
   * @param other the other time to compare to, not null
   * @return true if this is equal to the instant of the specified time
   */
  public boolean isEqual(OffsetTime other);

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
   * Outputs this time as a `String`, such as `10:15:30+01:00`.
   * @return a string representation of this time, not null
   */
  public String toString();
}
