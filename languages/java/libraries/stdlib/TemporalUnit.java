import java.time.temporal.TemporalUnit;

/**
 * A unit of date-time, such as Days or Hours.
 */
public interface TemporalUnit {

  /**
   * Gets the duration of this unit, which may be an estimate.
   * @return the duration of this unit, which may be an estimate, not null
   */
  public Duration getDuration();

  /**
   * Checks if the duration of the unit is an estimate.
   * @return true if the duration is estimated, false if accurate
   */
  public boolean isDurationEstimated();

  /**
   * Checks if this unit represents a component of a date.
   * @return true if this unit is a component of a date
   */
  public boolean isDateBased();

  /**
   * Checks if this unit represents a component of a time.
   * @return true if this unit is a component of a time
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
