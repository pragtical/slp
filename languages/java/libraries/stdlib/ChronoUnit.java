import java.time.temporal.ChronoUnit;

/**
 * A standard set of date periods units.
 */
public class ChronoUnit extends TemporalUnit {

  /**
   * Return the ChronoUnit constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static ChronoUnit[] values();

  /**
   * Look up a ChronoUnit constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static ChronoUnit valueOf(String name);

  /**
   * Unit that represents the concept of a nanosecond, the smallest supported unit of time.
   */
  public static final ChronoUnit NANOS;

  /**
   * Unit that represents the concept of a microsecond.
   */
  public static final ChronoUnit MICROS;

  /**
   * Unit that represents the concept of a millisecond.
   */
  public static final ChronoUnit MILLIS;

  /**
   * Unit that represents the concept of a second.
   */
  public static final ChronoUnit SECONDS;

  /**
   * Unit that represents the concept of a minute.
   */
  public static final ChronoUnit MINUTES;

  /**
   * Unit that represents the concept of an hour.
   */
  public static final ChronoUnit HOURS;

  /**
   * Unit that represents the concept of half a day, as used in AM/PM.
   */
  public static final ChronoUnit HALF_DAYS;

  /**
   * Unit that represents the concept of a day.
   */
  public static final ChronoUnit DAYS;

  /**
   * Unit that represents the concept of a week.
   */
  public static final ChronoUnit WEEKS;

  /**
   * Unit that represents the concept of a month.
   */
  public static final ChronoUnit MONTHS;

  /**
   * Unit that represents the concept of a year.
   */
  public static final ChronoUnit YEARS;

  /**
   * Unit that represents the concept of a decade.
   */
  public static final ChronoUnit DECADES;

  /**
   * Unit that represents the concept of a century.
   */
  public static final ChronoUnit CENTURIES;

  /**
   * Unit that represents the concept of a millennium.
   */
  public static final ChronoUnit MILLENNIA;

  /**
   * Unit that represents the concept of an era.
   */
  public static final ChronoUnit ERAS;

  /**
   * Artificial unit that represents the concept of forever.
   */
  public static final ChronoUnit FOREVER;

  /**
   * Gets the estimated duration of this unit in the ISO calendar system.
   * @return the estimated duration of this unit, not null
   */
  public Duration getDuration();

  /**
   * Checks if the duration of the unit is an estimate.
   * @return true if the duration is estimated, false if accurate
   */
  public boolean isDurationEstimated();

  /**
   * Checks if this unit is a date unit.
   * @return true if a date unit, false if a time unit
   */
  public boolean isDateBased();

  /**
   * Checks if this unit is a time unit.
   * @return true if a time unit, false if a date unit
   */
  public boolean isTimeBased();

  /**
   * Checks if this unit is supported by the specified temporal object.
   * @param temporal the temporal object to check, not null
   * @return true if the unit is supported
   */
  public boolean isSupportedBy(Temporal temporal);

  /**
   * Returns a copy of the specified temporal object with the specified period added.
   * @param temporal the temporal object to adjust, not null
   * @param amount the amount of this unit to add, positive or negative
   * @return the adjusted temporal object, not null
   * @throws DateTimeException if the amount cannot be added
   * @throws UnsupportedTemporalTypeException if the unit is not supported by the temporal
   */
  public R addTo(R temporal, long amount);

  /**
   * Calculates the amount of time between two temporal objects.
   * @param temporal1Inclusive the base temporal object, not null
   * @param temporal2Exclusive the other temporal object, exclusive, not null
   * @return the amount of time between temporal1Inclusive and temporal2Exclusive in terms of this unit; positive if temporal2Exclusive is later than temporal1Inclusive, negative if earlier
   * @throws DateTimeException if the amount cannot be calculated, or the end temporal cannot be converted to the same type as the start temporal
   * @throws UnsupportedTemporalTypeException if the unit is not supported by the temporal
   * @throws ArithmeticException if numeric overflow occurs
   */
  public long between(Temporal temporal1Inclusive, Temporal temporal2Exclusive);

  /**
   * Gets a descriptive name for the unit.
   * @return the name of this unit, not null
   */
  public String toString();
}
