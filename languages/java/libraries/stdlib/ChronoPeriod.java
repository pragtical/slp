import java.time.chrono.ChronoPeriod;

/**
 * A date-based amount of time, such as '3 years, 4 months and 5 days' in an arbitrary chronology, intended for advanced globalization use cases.
 */
public interface ChronoPeriod extends TemporalAmount {

  /**
   * Obtains a `ChronoPeriod` consisting of amount of time between two dates.
   * @param startDateInclusive the start date, inclusive, specifying the chronology of the calculation, not null
   * @param endDateExclusive the end date, exclusive, in any chronology, not null
   * @return the period between this date and the end date, not null
   */
  public static ChronoPeriod between(ChronoLocalDate startDateInclusive, ChronoLocalDate endDateExclusive);

  /**
   * Gets the value of the requested unit.
   * @param unit the `TemporalUnit` for which to return the value
   * @return the long value of the unit
   * @throws DateTimeException if the unit is not supported
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   */
  public long get(TemporalUnit unit);

  /**
   * Gets the set of units supported by this period.
   * @return a list containing the supported units, not null
   */
  public List<TemporalUnit> getUnits();

  /**
   * Gets the chronology that defines the meaning of the supported units.
   * @return the chronology defining the period, not null
   */
  public Chronology getChronology();

  /**
   * Checks if all the supported units of this period are zero.
   * @return true if this period is zero-length
   */
  public boolean isZero();

  /**
   * Checks if any of the supported units of this period are negative.
   * @return true if any unit of this period is negative
   */
  public boolean isNegative();

  /**
   * Returns a copy of this period with the specified period added.
   * @param amountToAdd the period to add, not null
   * @return a `ChronoPeriod` based on this period with the requested period added, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoPeriod plus(TemporalAmount amountToAdd);

  /**
   * Returns a copy of this period with the specified period subtracted.
   * @param amountToSubtract the period to subtract, not null
   * @return a `ChronoPeriod` based on this period with the requested period subtracted, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoPeriod minus(TemporalAmount amountToSubtract);

  /**
   * Returns a new instance with each amount in this period in this period multiplied by the specified scalar.
   * @param scalar the scalar to multiply by, not null
   * @return a `ChronoPeriod` based on this period with the amounts multiplied by the scalar, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoPeriod multipliedBy(int scalar);

  /**
   * Returns a new instance with each amount in this period negated.
   * @return a `ChronoPeriod` based on this period with the amounts negated, not null
   * @throws ArithmeticException if numeric overflow occurs, which only happens if one of the units has the value `Long.MIN_VALUE`
   */
  public ChronoPeriod negated();

  /**
   * Returns a copy of this period with the amounts of each unit normalized.
   * @return a `ChronoPeriod` based on this period with the amounts of each unit normalized, not null
   * @throws ArithmeticException if numeric overflow occurs
   */
  public ChronoPeriod normalized();

  /**
   * Adds this period to the specified temporal object.
   * @param temporal the temporal object to adjust, not null
   * @return an object of the same type with the adjustment made, not null
   * @throws DateTimeException if unable to add
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal addTo(Temporal temporal);

  /**
   * Subtracts this period from the specified temporal object.
   * @param temporal the temporal object to adjust, not null
   * @return an object of the same type with the adjustment made, not null
   * @throws DateTimeException if unable to subtract
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal subtractFrom(Temporal temporal);

  /**
   * Checks if this period is equal to another period, including the chronology.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other period
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this period.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Outputs this period as a `String`.
   * @return a string representation of this period, not null
   */
  public String toString();
}
