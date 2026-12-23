import java.time.temporal.TemporalAmount;

/**
 * Framework-level interface defining an amount of time, such as "6 hours", "8 days" or "2 years and 3 months".
 */
public interface TemporalAmount {

  /**
   * Returns the value of the requested unit.
   * @param unit the `TemporalUnit` for which to return the value
   * @return the long value of the unit
   * @throws DateTimeException if a value for the unit cannot be obtained
   * @throws UnsupportedTemporalTypeException if the `unit` is not supported
   */
  public long get(TemporalUnit unit);

  /**
   * Returns the list of units uniquely defining the value of this TemporalAmount.
   * @return the List of `TemporalUnits`; not null
   */
  public List<TemporalUnit> getUnits();

  /**
   * Adds to the specified temporal object.
   * @param temporal the temporal object to add the amount to, not null
   * @return an object of the same observable type with the addition made, not null
   * @throws DateTimeException if unable to add
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal addTo(Temporal temporal);

  /**
   * Subtracts this object from the specified temporal object.
   * @param temporal the temporal object to subtract the amount from, not null
   * @return an object of the same observable type with the subtraction made, not null
   * @throws DateTimeException if unable to subtract
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal subtractFrom(Temporal temporal);
}
