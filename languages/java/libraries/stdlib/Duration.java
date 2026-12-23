import java.time.Duration;

/**
 * A time-based amount of time, such as '34.5 seconds'.
 */
public class Duration extends TemporalAmount, Comparable, Serializable {

  /**
   * Constant for a duration of zero.
   */
  public static final Duration ZERO;

  /**
   * The minimum supported `Duration`, which is `Long#MIN_VALUE` seconds.
   */
  public static final Duration MIN;

  /**
   * The maximum supported `Duration`, which is `Long#MAX_VALUE` seconds and `999,999,999` nanoseconds.
   */
  public static final Duration MAX;

  /**
   * Obtains a `Duration` representing a number of standard 24 hour days.
   * @param days the number of days, positive or negative
   * @return a `Duration`, not null
   * @throws ArithmeticException if the input days exceeds the capacity of `Duration`
   */
  public static Duration ofDays(long days);

  /**
   * Obtains a `Duration` representing a number of standard hours.
   * @param hours the number of hours, positive or negative
   * @return a `Duration`, not null
   * @throws ArithmeticException if the input hours exceeds the capacity of `Duration`
   */
  public static Duration ofHours(long hours);

  /**
   * Obtains a `Duration` representing a number of standard minutes.
   * @param minutes the number of minutes, positive or negative
   * @return a `Duration`, not null
   * @throws ArithmeticException if the input minutes exceeds the capacity of `Duration`
   */
  public static Duration ofMinutes(long minutes);

  /**
   * Obtains a `Duration` representing a number of seconds.
   * @param seconds the number of seconds, positive or negative
   * @return a `Duration`, not null
   */
  public static Duration ofSeconds(long seconds);

  /**
   * Obtains a `Duration` representing a number of seconds and an adjustment in nanoseconds.
   * @param seconds the number of seconds, positive or negative
   * @param nanoAdjustment the nanosecond adjustment to the number of seconds, positive or negative
   * @return a `Duration`, not null
   * @throws ArithmeticException if the adjustment causes the seconds to exceed the capacity of `Duration`
   */
  public static Duration ofSeconds(long seconds, long nanoAdjustment);

  /**
   * Obtains a `Duration` representing a number of milliseconds.
   * @param millis the number of milliseconds, positive or negative
   * @return a `Duration`, not null
   */
  public static Duration ofMillis(long millis);

  /**
   * Obtains a `Duration` representing a number of nanoseconds.
   * @param nanos the number of nanoseconds, positive or negative
   * @return a `Duration`, not null
   */
  public static Duration ofNanos(long nanos);

  /**
   * Obtains a `Duration` representing an amount in the specified unit.
   * @param amount the amount of the duration, measured in terms of the unit, positive or negative
   * @param unit the unit that the duration is measured in, must have an exact duration, not null
   * @return a `Duration`, not null
   * @throws DateTimeException if the unit has an estimated duration
   * @throws ArithmeticException if a numeric overflow occurs
   */
  public static Duration of(long amount, TemporalUnit unit);

  /**
   * Obtains an instance of `Duration` from a temporal amount.
   * @param amount the temporal amount to convert, not null
   * @return the equivalent duration, not null
   * @throws DateTimeException if unable to convert to a `Duration`
   * @throws ArithmeticException if numeric overflow occurs
   */
  public static Duration from(TemporalAmount amount);

  /**
   * Obtains a `Duration` from a text string such as `PnDTnHnMn.nS`.
   * @param text the text to parse, not null
   * @return the parsed duration, not null
   * @throws DateTimeParseException if the text cannot be parsed to a duration
   */
  public static Duration parse(CharSequence text);

  /**
   * Obtains a `Duration` representing the duration between two temporal objects.
   * @param startInclusive the start instant, inclusive, not null
   * @param endExclusive the end instant, exclusive, not null
   * @return a `Duration`, not null
   * @throws DateTimeException if the seconds between the temporals cannot be obtained
   * @throws ArithmeticException if the calculation exceeds the capacity of `Duration`
   */
  public static Duration between(Temporal startInclusive, Temporal endExclusive);

  /**
   * Gets the value of the requested unit.
   * @param unit the `TemporalUnit` for which to return the value
   * @return the long value of the unit
   * @throws DateTimeException if the unit is not supported
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   */
  public long get(TemporalUnit unit);

  /**
   * Gets the set of units supported by this duration.
   * @return a list containing the seconds and nanos units, not null
   */
  public List<TemporalUnit> getUnits();

  /**
   * Checks if this duration is positive, excluding zero.
   * @return true if this duration has a total length greater than zero
   */
  public boolean isPositive();

  /**
   * Checks if this duration is zero length.
   * @return true if this duration has a total length equal to zero
   */
  public boolean isZero();

  /**
   * Checks if this duration is negative, excluding zero.
   * @return true if this duration has a total length less than zero
   */
  public boolean isNegative();

  /**
   * Gets the number of seconds in this duration.
   * @return the whole seconds part of the length of the duration, positive or negative
   */
  public long getSeconds();

  /**
   * Gets the number of nanoseconds within the second in this duration.
   * @return the nanoseconds within the second part of the length of the duration, from 0 to 999,999,999
   */
  public int getNano();

  /**
   * Returns a copy of this duration with the specified amount of seconds.
   * @param seconds the seconds to represent, may be negative
   * @return a `Duration` based on this duration with the requested seconds, not null
   */
  public Duration withSeconds(long seconds);

  /**
   * Returns a copy of this duration with the specified nano-of-second.
   * @param nanoOfSecond the nano-of-second to represent, from 0 to 999,999,999
   * @return a `Duration` based on this duration with the requested nano-of-second, not null
   * @throws DateTimeException if the nano-of-second is invalid
   */
  public Duration withNanos(int nanoOfSecond);

  /**
   * Returns a copy of this duration with the specified duration added.
   * @param duration the duration to add, positive or negative, not null
   * @return a `Duration` based on this duration with the specified duration added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration plus(Duration duration);

  /**
   * Returns a copy of this duration with the specified duration added.
   * @param amountToAdd the amount to add, measured in terms of the unit, positive or negative
   * @param unit the unit that the amount is measured in, must have an exact duration, not null
   * @return a `Duration` based on this duration with the specified duration added, not null
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration plus(long amountToAdd, TemporalUnit unit);

  /**
   * Returns a copy of this duration with the specified duration in standard 24 hour days added.
   * @param daysToAdd the days to add, positive or negative
   * @return a `Duration` based on this duration with the specified days added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration plusDays(long daysToAdd);

  /**
   * Returns a copy of this duration with the specified duration in hours added.
   * @param hoursToAdd the hours to add, positive or negative
   * @return a `Duration` based on this duration with the specified hours added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration plusHours(long hoursToAdd);

  /**
   * Returns a copy of this duration with the specified duration in minutes added.
   * @param minutesToAdd the minutes to add, positive or negative
   * @return a `Duration` based on this duration with the specified minutes added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration plusMinutes(long minutesToAdd);

  /**
   * Returns a copy of this duration with the specified duration in seconds added.
   * @param secondsToAdd the seconds to add, positive or negative
   * @return a `Duration` based on this duration with the specified seconds added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration plusSeconds(long secondsToAdd);

  /**
   * Returns a copy of this duration with the specified duration in milliseconds added.
   * @param millisToAdd the milliseconds to add, positive or negative
   * @return a `Duration` based on this duration with the specified milliseconds added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration plusMillis(long millisToAdd);

  /**
   * Returns a copy of this duration with the specified duration in nanoseconds added.
   * @param nanosToAdd the nanoseconds to add, positive or negative
   * @return a `Duration` based on this duration with the specified nanoseconds added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration plusNanos(long nanosToAdd);

  /**
   * Returns a copy of this duration with the specified duration subtracted.
   * @param duration the duration to subtract, positive or negative, not null
   * @return a `Duration` based on this duration with the specified duration subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration minus(Duration duration);

  /**
   * Returns a copy of this duration with the specified duration subtracted.
   * @param amountToSubtract the amount to subtract, measured in terms of the unit, positive or negative
   * @param unit the unit that the amount is measured in, must have an exact duration, not null
   * @return a `Duration` based on this duration with the specified duration subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration minus(long amountToSubtract, TemporalUnit unit);

  /**
   * Returns a copy of this duration with the specified duration in standard 24 hour days subtracted.
   * @param daysToSubtract the days to subtract, positive or negative
   * @return a `Duration` based on this duration with the specified days subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration minusDays(long daysToSubtract);

  /**
   * Returns a copy of this duration with the specified duration in hours subtracted.
   * @param hoursToSubtract the hours to subtract, positive or negative
   * @return a `Duration` based on this duration with the specified hours subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration minusHours(long hoursToSubtract);

  /**
   * Returns a copy of this duration with the specified duration in minutes subtracted.
   * @param minutesToSubtract the minutes to subtract, positive or negative
   * @return a `Duration` based on this duration with the specified minutes subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration minusMinutes(long minutesToSubtract);

  /**
   * Returns a copy of this duration with the specified duration in seconds subtracted.
   * @param secondsToSubtract the seconds to subtract, positive or negative
   * @return a `Duration` based on this duration with the specified seconds subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration minusSeconds(long secondsToSubtract);

  /**
   * Returns a copy of this duration with the specified duration in milliseconds subtracted.
   * @param millisToSubtract the milliseconds to subtract, positive or negative
   * @return a `Duration` based on this duration with the specified milliseconds subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration minusMillis(long millisToSubtract);

  /**
   * Returns a copy of this duration with the specified duration in nanoseconds subtracted.
   * @param nanosToSubtract the nanoseconds to subtract, positive or negative
   * @return a `Duration` based on this duration with the specified nanoseconds subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration minusNanos(long nanosToSubtract);

  /**
   * Returns a copy of this duration multiplied by the scalar.
   * @param multiplicand the value to multiply the duration by, positive or negative
   * @return a `Duration` based on this duration multiplied by the specified scalar, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration multipliedBy(long multiplicand);

  /**
   * Returns a copy of this duration divided by the specified value.
   * @param divisor the value to divide the duration by, positive or negative, not zero
   * @return a `Duration` based on this duration divided by the specified divisor, not null
   * @throws ArithmeticException if the divisor is zero or if numeric overflow occurs
   */
  public Duration dividedBy(long divisor);

  /**
   * Returns number of whole times a specified Duration occurs within this Duration.
   * @param divisor the value to divide the duration by, positive or negative, not null
   * @return number of whole times, rounded toward zero, a specified `Duration` occurs within this Duration, may be negative
   * @throws ArithmeticException if the divisor is zero, or if numeric overflow occurs
   */
  public long dividedBy(Duration divisor);

  /**
   * Returns a copy of this duration with the length negated.
   * @return a `Duration` based on this duration with the amount negated, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration negated();

  /**
   * Returns a copy of this duration with a positive length.
   * @return a `Duration` based on this duration with an absolute length, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Duration abs();

  /**
   * Adds this duration to the specified temporal object.
   * @param temporal the temporal object to adjust, not null
   * @return an object of the same type with the adjustment made, not null
   * @throws DateTimeException if unable to add
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal addTo(Temporal temporal);

  /**
   * Subtracts this duration from the specified temporal object.
   * @param temporal the temporal object to adjust, not null
   * @return an object of the same type with the adjustment made, not null
   * @throws DateTimeException if unable to subtract
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal subtractFrom(Temporal temporal);

  /**
   * Gets the number of days in this duration.
   * @return the number of days in the duration, may be negative
   */
  public long toDays();

  /**
   * Gets the number of hours in this duration.
   * @return the number of hours in the duration, may be negative
   */
  public long toHours();

  /**
   * Gets the number of minutes in this duration.
   * @return the number of minutes in the duration, may be negative
   */
  public long toMinutes();

  /**
   * Gets the number of seconds in this duration.
   * @return the whole seconds part of the length of the duration, positive or negative
   */
  public long toSeconds();

  /**
   * Converts this duration to the total length in milliseconds.
   * @return the total length of the duration in milliseconds
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long toMillis();

  /**
   * Converts this duration to the total length in nanoseconds expressed as a `long`.
   * @return the total length of the duration in nanoseconds
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long toNanos();

  /**
   * Extracts the number of days in the duration.
   * @return the number of days in the duration, may be negative
   */
  public long toDaysPart();

  /**
   * Extracts the number of hours part in the duration.
   * @return the number of hours part in the duration, may be negative
   */
  public int toHoursPart();

  /**
   * Extracts the number of minutes part in the duration.
   * @return the number of minutes parts in the duration, may be negative
   */
  public int toMinutesPart();

  /**
   * Extracts the number of seconds part in the duration.
   * @return the number of seconds parts in the duration, may be negative
   */
  public int toSecondsPart();

  /**
   * Extracts the number of milliseconds part of the duration.
   * @return the number of milliseconds part of the duration.
   */
  public int toMillisPart();

  /**
   * Get the nanoseconds part within seconds of the duration.
   * @return the nanoseconds within the second part of the length of the duration, from 0 to 999,999,999
   */
  public int toNanosPart();

  /**
   * Returns a copy of this `Duration` truncated to the specified unit.
   * @param unit the unit to truncate to, not null
   * @return a `Duration` based on this duration with the time truncated, not null
   * @throws DateTimeException if the unit is invalid for truncation
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   */
  public Duration truncatedTo(TemporalUnit unit);

  /**
   * Compares this duration to the specified `Duration`.
   * @param otherDuration the other duration to compare to, not null
   * @return the comparator value, that is less than zero if this duration is less than `otherDuration`, zero if they are equal, greater than zero if this duration is greater than `otherDuration`
   */
  public int compareTo(Duration otherDuration);

  /**
   * Checks if this duration is equal to the specified `Duration`.
   * @param other the other duration, null returns false
   * @return true if the other duration is equal to this one
   */
  public boolean equals(Object other);

  /**
   * A hash code for this duration.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * A string representation of this duration using ISO-8601 seconds based representation, such as `PT8H6M12.345S`.
   * @return an ISO-8601 representation of this duration, not null
   */
  public String toString();
}
