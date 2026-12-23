import java.time.InstantSource;

/**
 * Provides access to the current instant.
 */
public interface InstantSource {

  /**
   * Obtains a source that returns the current instant using the best available system clock.
   * @return a source that uses the best available system clock, not null
   */
  public static InstantSource system();

  /**
   * Obtains a source that returns instants from the specified source truncated to the nearest occurrence of the specified duration.
   * @param baseSource the base source to base the ticking source on, not null
   * @param tickDuration the duration of each visible tick, not negative, not null
   * @return a source that ticks in whole units of the duration, not null
   * @throws IllegalArgumentException if the duration is negative, or has a part smaller than a whole millisecond such that the whole duration is not divisible into one second
   * @throws ArithmeticException if the duration is too large to be represented as nanos
   */
  public static InstantSource tick(InstantSource baseSource, Duration tickDuration);

  /**
   * Obtains a source that always returns the same instant.
   * @param fixedInstant the instant to use, not null
   * @return a source that always returns the same instant, not null
   */
  public static InstantSource fixed(Instant fixedInstant);

  /**
   * Obtains a source that returns instants from the specified source with the specified duration added.
   * @param baseSource the base source to add the duration to, not null
   * @param offsetDuration the duration to add, not null
   * @return a source based on the base source with the duration added, not null
   */
  public static InstantSource offset(InstantSource baseSource, Duration offsetDuration);

  /**
   * Gets the current instant of the source.
   * @return the current instant from this source, not null
   * @throws DateTimeException if the instant cannot be obtained, not thrown by most implementations
   */
  public Instant instant();

  /**
   * Gets the current millisecond instant of the source.
   * @return the current millisecond instant from this source, measured from the Java epoch of 1970-01-01T00:00Z (UTC), not null
   * @throws DateTimeException if the instant cannot be obtained, not thrown by most implementations
   */
  public long millis();

  /**
   * Returns a clock with the specified time-zone.
   * @param zone the time-zone to use, not null
   * @return a clock based on this source with the specified time-zone, not null
   */
  public Clock withZone(ZoneId zone);
}
