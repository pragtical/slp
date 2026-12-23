import java.util.concurrent.TimeUnit;

/**
 * A `TimeUnit` represents time durations at a given unit of granularity and provides utility methods to convert across units, and to perform timing and delay operations in these units.
 */
public class TimeUnit {

  /**
   * Return the TimeUnit constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static TimeUnit[] values();

  /**
   * Look up a TimeUnit constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static TimeUnit valueOf(String name);

  /**
   * Time unit representing one thousandth of a microsecond.
   */
  public static final TimeUnit NANOSECONDS;

  /**
   * Time unit representing one thousandth of a millisecond.
   */
  public static final TimeUnit MICROSECONDS;

  /**
   * Time unit representing one thousandth of a second.
   */
  public static final TimeUnit MILLISECONDS;

  /**
   * Time unit representing one second.
   */
  public static final TimeUnit SECONDS;

  /**
   * Time unit representing sixty seconds.
   */
  public static final TimeUnit MINUTES;

  /**
   * Time unit representing sixty minutes.
   */
  public static final TimeUnit HOURS;

  /**
   * Time unit representing twenty four hours.
   */
  public static final TimeUnit DAYS;

  /**
   * Converts the given time duration in the given unit to this unit.
   * @param sourceDuration the time duration in the given `sourceUnit`
   * @param sourceUnit the unit of the `sourceDuration` argument
   * @return the converted duration in this unit, or `Long.MIN_VALUE` if conversion would negatively overflow, or `Long.MAX_VALUE` if it would positively overflow.
   */
  public long convert(long sourceDuration, TimeUnit sourceUnit);

  /**
   * Converts the given time duration to this unit.
   * @param duration the time duration
   * @return the converted duration in this unit, or `Long.MIN_VALUE` if conversion would negatively overflow, or `Long.MAX_VALUE` if it would positively overflow.
   * @throws NullPointerException if `duration` is null
   */
  public long convert(Duration duration);

  /**
   * Equivalent to `NANOSECONDS.convert(duration, this)`.
   * @param duration the duration
   * @return the converted duration, or `Long.MIN_VALUE` if conversion would negatively overflow, or `Long.MAX_VALUE` if it would positively overflow.
   */
  public long toNanos(long duration);

  /**
   * Equivalent to `MICROSECONDS.convert(duration, this)`.
   * @param duration the duration
   * @return the converted duration, or `Long.MIN_VALUE` if conversion would negatively overflow, or `Long.MAX_VALUE` if it would positively overflow.
   */
  public long toMicros(long duration);

  /**
   * Equivalent to `MILLISECONDS.convert(duration, this)`.
   * @param duration the duration
   * @return the converted duration, or `Long.MIN_VALUE` if conversion would negatively overflow, or `Long.MAX_VALUE` if it would positively overflow.
   */
  public long toMillis(long duration);

  /**
   * Equivalent to `SECONDS.convert(duration, this)`.
   * @param duration the duration
   * @return the converted duration, or `Long.MIN_VALUE` if conversion would negatively overflow, or `Long.MAX_VALUE` if it would positively overflow.
   */
  public long toSeconds(long duration);

  /**
   * Equivalent to `MINUTES.convert(duration, this)`.
   * @param duration the duration
   * @return the converted duration, or `Long.MIN_VALUE` if conversion would negatively overflow, or `Long.MAX_VALUE` if it would positively overflow.
   */
  public long toMinutes(long duration);

  /**
   * Equivalent to `HOURS.convert(duration, this)`.
   * @param duration the duration
   * @return the converted duration, or `Long.MIN_VALUE` if conversion would negatively overflow, or `Long.MAX_VALUE` if it would positively overflow.
   */
  public long toHours(long duration);

  /**
   * Equivalent to `DAYS.convert(duration, this)`.
   * @param duration the duration
   * @return the converted duration
   */
  public long toDays(long duration);

  /**
   * Performs a timed `Object.wait` using this time unit.
   * @param obj the object to wait on
   * @param timeout the maximum time to wait. If less than or equal to zero, do not wait at all.
   * @throws IllegalMonitorStateException if the current thread is not the owner of the object's monitor.
   * @throws InterruptedException if interrupted while waiting
   */
  public void timedWait(Object obj, long timeout);

  /**
   * Performs a timed `Thread.join` using this time unit.
   * @param thread the thread to wait for
   * @param timeout the maximum time to wait. If less than or equal to zero, do not wait at all.
   * @throws InterruptedException if interrupted while waiting
   */
  public void timedJoin(Thread thread, long timeout);

  /**
   * Performs a `Thread.sleep` using this time unit.
   * @param timeout the minimum time to sleep. If less than or equal to zero, do not sleep at all.
   * @throws InterruptedException if interrupted while sleeping
   */
  public void sleep(long timeout);

  /**
   * Converts this `TimeUnit` to the equivalent `ChronoUnit`.
   * @return the converted equivalent ChronoUnit
   */
  public ChronoUnit toChronoUnit();

  /**
   * Converts a `ChronoUnit` to the equivalent `TimeUnit`.
   * @param chronoUnit the ChronoUnit to convert
   * @return the converted equivalent TimeUnit
   * @throws IllegalArgumentException if `chronoUnit` has no equivalent TimeUnit
   * @throws NullPointerException if `chronoUnit` is null
   */
  public static TimeUnit of(ChronoUnit chronoUnit);
}
