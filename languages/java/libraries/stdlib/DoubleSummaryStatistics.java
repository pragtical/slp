import java.util.DoubleSummaryStatistics;

/**
 * A state object for collecting statistics such as count, min, max, sum, and average.
 */
public class DoubleSummaryStatistics extends DoubleConsumer {

  /**
   * Constructs an empty instance with zero count, zero sum, `Double.POSITIVE_INFINITY` min, `Double.NEGATIVE_INFINITY` max and zero average.
   */
  public DoubleSummaryStatistics();

  /**
   * Constructs a non-empty instance with the specified `count`, `min`, `max`, and `sum`.
   * @param count the count of values
   * @param min the minimum value
   * @param max the maximum value
   * @param sum the sum of all values
   * @throws IllegalArgumentException if the arguments are inconsistent
   */
  public DoubleSummaryStatistics(long count, double min, double max, double sum);

  /**
   * Records another value into the summary information.
   * @param value the input value
   */
  public void accept(double value);

  /**
   * Combines the state of another `DoubleSummaryStatistics` into this one.
   * @param other another `DoubleSummaryStatistics`
   * @throws NullPointerException if `other` is null
   */
  public void combine(DoubleSummaryStatistics other);

  /**
   * Return the count of values recorded.
   * @return the count of values
   */
  public long getCount();

  /**
   * Returns the sum of values recorded, or zero if no values have been recorded.
   * @return the sum of values, or zero if none
   */
  public double getSum();

  /**
   * Returns the minimum recorded value, `Double.NaN` if any recorded value was NaN or `Double.POSITIVE_INFINITY` if no values were recorded.
   * @return the minimum recorded value, `Double.NaN` if any recorded value was NaN or `Double.POSITIVE_INFINITY` if no values were recorded
   */
  public double getMin();

  /**
   * Returns the maximum recorded value, `Double.NaN` if any recorded value was NaN or `Double.NEGATIVE_INFINITY` if no values were recorded.
   * @return the maximum recorded value, `Double.NaN` if any recorded value was NaN or `Double.NEGATIVE_INFINITY` if no values were recorded
   */
  public double getMax();

  /**
   * Returns the arithmetic mean of values recorded, or zero if no values have been recorded.
   * @return the arithmetic mean of values, or zero if none
   */
  public double getAverage();

  /**
   * Returns a non-empty string representation of this object suitable for debugging.
   */
  public String toString();
}
