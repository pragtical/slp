import java.time.temporal.TemporalAdjuster;

/**
 * Strategy for adjusting a temporal object.
 */
public interface TemporalAdjuster {

  /**
   * Adjusts the specified temporal object.
   * @param temporal the temporal object to adjust, not null
   * @return an object of the same observable type with the adjustment made, not null
   * @throws DateTimeException if unable to make the adjustment
   * @throws ArithmeticException if numeric overflow occurs
   */
  public Temporal adjustInto(Temporal temporal);
}
