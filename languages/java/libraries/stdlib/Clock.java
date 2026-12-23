import java.time.Clock;

/**
 * A clock providing access to the current instant, date and time using a time-zone.
 */
public class Clock extends InstantSource {

  /**
   * Obtains a clock that returns the current instant using the best available system clock, converting to date and time using the UTC time-zone.
   * @return a clock that uses the best available system clock in the UTC zone, not null
   */
  public static Clock systemUTC();

  /**
   * Obtains a clock that returns the current instant using the best available system clock, converting to date and time using the default time-zone.
   * @return a clock that uses the best available system clock in the default zone, not null
   */
  public static Clock systemDefaultZone();

  /**
   * Obtains a clock that returns the current instant using the best available system clock.
   * @param zone the time-zone to use to convert the instant to date-time, not null
   * @return a clock that uses the best available system clock in the specified zone, not null
   */
  public static Clock system(ZoneId zone);

  /**
   * Obtains a clock that returns the current instant ticking in whole milliseconds using the best available system clock.
   * @param zone the time-zone to use to convert the instant to date-time, not null
   * @return a clock that ticks in whole milliseconds using the specified zone, not null
   */
  public static Clock tickMillis(ZoneId zone);

  /**
   * Obtains a clock that returns the current instant ticking in whole seconds using the best available system clock.
   * @param zone the time-zone to use to convert the instant to date-time, not null
   * @return a clock that ticks in whole seconds using the specified zone, not null
   */
  public static Clock tickSeconds(ZoneId zone);

  /**
   * Obtains a clock that returns the current instant ticking in whole minutes using the best available system clock.
   * @param zone the time-zone to use to convert the instant to date-time, not null
   * @return a clock that ticks in whole minutes using the specified zone, not null
   */
  public static Clock tickMinutes(ZoneId zone);

  /**
   * Obtains a clock that returns instants from the specified clock truncated to the nearest occurrence of the specified duration.
   * @param baseClock the base clock to base the ticking clock on, not null
   * @param tickDuration the duration of each visible tick, not negative, not null
   * @return a clock that ticks in whole units of the duration, not null
   * @throws IllegalArgumentException if the duration is negative, or has a part smaller than a whole millisecond such that the whole duration is not divisible into one second
   * @throws ArithmeticException if the duration is too large to be represented as nanos
   */
  public static Clock tick(Clock baseClock, Duration tickDuration);

  /**
   * Obtains a clock that always returns the same instant.
   * @param fixedInstant the instant to use as the clock, not null
   * @param zone the time-zone to use to convert the instant to date-time, not null
   * @return a clock that always returns the same instant, not null
   */
  public static Clock fixed(Instant fixedInstant, ZoneId zone);

  /**
   * Obtains a clock that returns instants from the specified clock with the specified duration added.
   * @param baseClock the base clock to add the duration to, not null
   * @param offsetDuration the duration to add, not null
   * @return a clock based on the base clock with the duration added, not null
   */
  public static Clock offset(Clock baseClock, Duration offsetDuration);

  /**
   * Gets the time-zone being used to create dates and times.
   * @return the time-zone being used to interpret instants, not null
   */
  public ZoneId getZone();

  /**
   * Returns a copy of this clock with a different time-zone.
   * @param zone the time-zone to change to, not null
   * @return a clock based on this clock with the specified time-zone, not null
   */
  public Clock withZone(ZoneId zone);

  /**
   * Gets the current millisecond instant of the clock.
   * @return the current millisecond instant from this clock, measured from the Java epoch of 1970-01-01T00:00Z (UTC), not null
   * @throws DateTimeException if the instant cannot be obtained, not thrown by most implementations
   */
  public long millis();

  /**
   * Gets the current instant of the clock.
   * @return the current instant from this clock, not null
   * @throws DateTimeException if the instant cannot be obtained, not thrown by most implementations
   */
  public Instant instant();

  /**
   * Checks if this clock is equal to another clock.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other clock
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this clock.
   * @return a suitable hash code
   */
  public int hashCode();
}
