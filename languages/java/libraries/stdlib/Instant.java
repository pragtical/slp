import java.time.Instant;

/**
 * An instantaneous point on the time-line.
 */
public class Instant extends Temporal, TemporalAdjuster, Comparable, Serializable {

  /**
   * Constant for the 1970-01-01T00:00:00Z epoch instant.
   */
  public static final Instant EPOCH;

  /**
   * The minimum supported `Instant`, '-1000000000-01-01T00:00Z'.
   */
  public static final Instant MIN;

  /**
   * The maximum supported `Instant`, '1000000000-12-31T23:59:59.999999999Z'.
   */
  public static final Instant MAX;

  /**
   * Obtains the current instant from the system clock.
   * @return the current instant using the system clock, not null
   */
  public static Instant now();

  /**
   * Obtains the current instant from the specified clock.
   * @param clock the clock to use, not null
   * @return the current instant, not null
   */
  public static Instant now(Clock clock);

  /**
   * Obtains an instance of `Instant` using seconds from the epoch of 1970-01-01T00:00:00Z.
   * @param epochSecond the number of seconds from 1970-01-01T00:00:00Z
   * @return an instant, not null
   * @throws DateTimeException if the instant exceeds the maximum or minimum instant
   */
  public static Instant ofEpochSecond(long epochSecond);

  /**
   * Obtains an instance of `Instant` using seconds from the epoch of 1970-01-01T00:00:00Z and nanosecond fraction of second.
   * @param epochSecond the number of seconds from 1970-01-01T00:00:00Z
   * @param nanoAdjustment the nanosecond adjustment to the number of seconds, positive or negative
   * @return an instant, not null
   * @throws DateTimeException if the instant exceeds the maximum or minimum instant
   * @throws ArithmeticException if numeric overflow occurs
   */
  public static Instant ofEpochSecond(long epochSecond, long nanoAdjustment);

  /**
   * Obtains an instance of `Instant` using milliseconds from the epoch of 1970-01-01T00:00:00Z.
   * @param epochMilli the number of milliseconds from 1970-01-01T00:00:00Z
   * @return an instant, not null
   */
  public static Instant ofEpochMilli(long epochMilli);

  /**
   * Obtains an instance of `Instant` from a temporal object.
   * @param temporal the temporal object to convert, not null
   * @return the instant, not null
   * @throws DateTimeException if unable to convert to an `Instant`
   */
  public static Instant from(TemporalAccessor temporal);

  /**
   * Obtains an instance of `Instant` from a text string such as `2007-12-03T10:15:30.00Z`.
   * @param text the text to parse, not null
   * @return the parsed instant, not null
   * @throws DateTimeParseException if the text cannot be parsed
   */
  public static Instant parse(CharSequence text);

  /**
   * Checks if the specified field is supported.
   * @param field the field to check, null returns false
   * @return true if the field is supported on this instant, false if not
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
   * Gets the value of the specified field from this instant as an `int`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained or the value is outside the range of valid values for the field
   * @throws UnsupportedTemporalTypeException if the field is not supported or the range of values exceeds an `int`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public int get(TemporalField field);

  /**
   * Gets the value of the specified field from this instant as a `long`.
   * @param field the field to get, not null
   * @return the value for the field
   * @throws DateTimeException if a value for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long getLong(TemporalField field);

  /**
   * Gets the number of seconds from the Java epoch of 1970-01-01T00:00:00Z.
   * @return the seconds from the epoch of 1970-01-01T00:00:00Z
   */
  public long getEpochSecond();

  /**
   * Gets the number of nanoseconds, later along the time-line, from the start of the second.
   * @return the nanoseconds within the second, always positive, never exceeds 999,999,999
   */
  public int getNano();

  /**
   * Returns an adjusted copy of this instant.
   * @param adjuster the adjuster to use, not null
   * @return an `Instant` based on `this` with the adjustment made, not null
   * @throws DateTimeException if the adjustment cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant with(TemporalAdjuster adjuster);

  /**
   * Returns a copy of this instant with the specified field set to a new value.
   * @param field the field to set in the result, not null
   * @param newValue the new value of the field in the result
   * @return an `Instant` based on `this` with the specified field set, not null
   * @throws DateTimeException if the field cannot be set
   * @throws UnsupportedTemporalTypeException if the field is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant with(TemporalField field, long newValue);

  /**
   * Returns a copy of this `Instant` truncated to the specified unit.
   * @param unit the unit to truncate to, not null
   * @return an `Instant` based on this instant with the time truncated, not null
   * @throws DateTimeException if the unit is invalid for truncation
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   */
  public Instant truncatedTo(TemporalUnit unit);

  /**
   * Returns a copy of this instant with the specified amount added.
   * @param amountToAdd the amount to add, not null
   * @return an `Instant` based on this instant with the addition made, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant plus(TemporalAmount amountToAdd);

  /**
   * Returns a copy of this instant with the specified duration added, with saturated semantics.
   * @param duration the duration to add, not null
   * @return an `Instant` based on this instant with the addition made, not null
   */
  public Instant plusSaturating(Duration duration);

  /**
   * Returns a copy of this instant with the specified amount added.
   * @param amountToAdd the amount of the unit to add to the result, may be negative
   * @param unit the unit of the amount to add, not null
   * @return an `Instant` based on this instant with the specified amount added, not null
   * @throws DateTimeException if the addition cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns a copy of this instant with the specified duration in seconds added.
   * @param secondsToAdd the seconds to add, positive or negative
   * @return an `Instant` based on this instant with the specified seconds added, not null
   * @throws DateTimeException if the result exceeds the maximum or minimum instant
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant plusSeconds(long secondsToAdd);

  /**
   * Returns a copy of this instant with the specified duration in milliseconds added.
   * @param millisToAdd the milliseconds to add, positive or negative
   * @return an `Instant` based on this instant with the specified milliseconds added, not null
   * @throws DateTimeException if the result exceeds the maximum or minimum instant
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant plusMillis(long millisToAdd);

  /**
   * Returns a copy of this instant with the specified duration in nanoseconds added.
   * @param nanosToAdd the nanoseconds to add, positive or negative
   * @return an `Instant` based on this instant with the specified nanoseconds added, not null
   * @throws DateTimeException if the result exceeds the maximum or minimum instant
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant plusNanos(long nanosToAdd);

  /**
   * Returns a copy of this instant with the specified amount subtracted.
   * @param amountToSubtract the amount to subtract, not null
   * @return an `Instant` based on this instant with the subtraction made, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant minus(TemporalAmount amountToSubtract);

  /**
   * Returns a copy of this instant with the specified amount subtracted.
   * @param amountToSubtract the amount of the unit to subtract from the result, may be negative
   * @param unit the unit of the amount to subtract, not null
   * @return an `Instant` based on this instant with the specified amount subtracted, not null
   * @throws DateTimeException if the subtraction cannot be made
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Returns a copy of this instant with the specified duration in seconds subtracted.
   * @param secondsToSubtract the seconds to subtract, positive or negative
   * @return an `Instant` based on this instant with the specified seconds subtracted, not null
   * @throws DateTimeException if the result exceeds the maximum or minimum instant
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant minusSeconds(long secondsToSubtract);

  /**
   * Returns a copy of this instant with the specified duration in milliseconds subtracted.
   * @param millisToSubtract the milliseconds to subtract, positive or negative
   * @return an `Instant` based on this instant with the specified milliseconds subtracted, not null
   * @throws DateTimeException if the result exceeds the maximum or minimum instant
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant minusMillis(long millisToSubtract);

  /**
   * Returns a copy of this instant with the specified duration in nanoseconds subtracted.
   * @param nanosToSubtract the nanoseconds to subtract, positive or negative
   * @return an `Instant` based on this instant with the specified nanoseconds subtracted, not null
   * @throws DateTimeException if the result exceeds the maximum or minimum instant
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Instant minusNanos(long nanosToSubtract);

  /**
   * Queries this instant using the specified query.
   * @param query the query to invoke, not null
   * @return the query result, null may be returned (defined by the query)
   * @throws DateTimeException if unable to query (defined by the query)
   * @throws ArithmeticException if numeric overflow occurs (defined by the query)
   */
  public R query(TemporalQuery<R> query);

  /**
   * Adjusts the specified temporal object to have this instant.
   * @param temporal the target object to be adjusted, not null
   * @return the adjusted object, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);

  /**
   * Calculates the amount of time until another instant in terms of the specified unit.
   * @param endExclusive the end date, exclusive, which is converted to an `Instant`, not null
   * @param unit the unit to measure the amount in, not null
   * @return the amount of time between this instant and the end instant
   * @throws DateTimeException if the amount cannot be calculated, or the end temporal cannot be converted to an `Instant`
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long until(Temporal endExclusive, TemporalUnit unit);

  /**
   * Calculates the `Duration` until another `Instant`.
   * @param endExclusive the end `Instant`, exclusive, not null
   * @return the `Duration` from this `Instant` until the specified `endExclusive` `Instant`
   */
  public Duration until(Instant endExclusive);

  /**
   * Combines this instant with an offset to create an `OffsetDateTime`.
   * @param offset the offset to combine with, not null
   * @return the offset date-time formed from this instant and the specified offset, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public OffsetDateTime atOffset(ZoneOffset offset);

  /**
   * Combines this instant with a time-zone to create a `ZonedDateTime`.
   * @param zone the zone to combine with, not null
   * @return the zoned date-time formed from this instant and the specified zone, not null
   * @throws DateTimeException if the result exceeds the supported range
   */
  public ZonedDateTime atZone(ZoneId zone);

  /**
   * Converts this instant to the number of milliseconds from the epoch of 1970-01-01T00:00:00Z.
   * @return the number of milliseconds since the epoch of 1970-01-01T00:00:00Z
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long toEpochMilli();

  /**
   * Compares this instant to the specified instant.
   * @param otherInstant the other instant to compare to, not null
   * @return the comparator value, that is less than zero if this instant is before `otherInstant`, zero if they are equal, or greater than zero if this instant is after `otherInstant`
   * @throws NullPointerException if otherInstant is null
   */
  public int compareTo(Instant otherInstant);

  /**
   * Checks if this instant is after the specified instant.
   * @param otherInstant the other instant to compare to, not null
   * @return true if this instant is after the specified instant
   * @throws NullPointerException if otherInstant is null
   */
  public boolean isAfter(Instant otherInstant);

  /**
   * Checks if this instant is before the specified instant.
   * @param otherInstant the other instant to compare to, not null
   * @return true if this instant is before the specified instant
   * @throws NullPointerException if otherInstant is null
   */
  public boolean isBefore(Instant otherInstant);

  /**
   * Checks if this instant is equal to the specified instant.
   * @param other the other instant, null returns false
   * @return true if the other instant is equal to this one
   */
  public boolean equals(Object other);

  /**
   * Returns a hash code for this instant.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * A string representation of this instant using ISO-8601 representation.
   * @return an ISO-8601 representation of this instant, not null
   */
  public String toString();
}
