import java.util.IntSummaryStatistics;

/**
 * A state object for collecting statistics such as count, min, max, sum, and average.
 */
public class IntSummaryStatistics extends IntConsumer {

  /**
   * Constructs an empty instance with zero count, zero sum, `Integer.MAX_VALUE` min, `Integer.MIN_VALUE` max and zero average.
   */
  public IntSummaryStatistics();

  /**
   * Constructs a non-empty instance with the specified `count`, `min`, `max`, and `sum`.
   * @param count the count of values
   * @param min the minimum value
   * @param max the maximum value
   * @param sum the sum of all values
   * @throws IllegalArgumentException if the arguments are inconsistent
   */
  public IntSummaryStatistics(long count, int min, int max, long sum);

  /**
   * Records a new value into the summary information
   * @param value the input value
   */
  public void accept(int value);

  /**
   * Combines the state of another `IntSummaryStatistics` into this one.
   * @param other another `IntSummaryStatistics`
   * @throws NullPointerException if `other` is null
   */
  public void combine(IntSummaryStatistics other);

  /**
   * Returns the count of values recorded.
   * @return the count of values
   */
  public long getCount();

  /**
   * Returns the sum of values recorded, or zero if no values have been recorded.
   * @return the sum of values, or zero if none
   */
  public long getSum();

  /**
   * Returns the minimum value recorded, or `Integer.MAX_VALUE` if no values have been recorded.
   * @return the minimum value, or `Integer.MAX_VALUE` if none
   */
  public int getMin();

  /**
   * Returns the maximum value recorded, or `Integer.MIN_VALUE` if no values have been recorded.
   * @return the maximum value, or `Integer.MIN_VALUE` if none
   */
  public int getMax();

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
