import java.util.LongSummaryStatistics;

/**
 * A state object for collecting statistics such as count, min, max, sum, and average.
 */
public class LongSummaryStatistics extends LongConsumer, IntConsumer {

  /**
   * Constructs an empty instance with zero count, zero sum, `Long.MAX_VALUE` min, `Long.MIN_VALUE` max and zero average.
   */
  public LongSummaryStatistics();

  /**
   * Constructs a non-empty instance with the specified `count`, `min`, `max`, and `sum`.
   * @param count the count of values
   * @param min the minimum value
   * @param max the maximum value
   * @param sum the sum of all values
   * @throws IllegalArgumentException if the arguments are inconsistent
   */
  public LongSummaryStatistics(long count, long min, long max, long sum);

  /**
   * Records a new `int` value into the summary information.
   * @param value the input value
   */
  public void accept(int value);

  /**
   * Records a new `long` value into the summary information.
   * @param value the input value
   */
  public void accept(long value);

  /**
   * Combines the state of another `LongSummaryStatistics` into this one.
   * @param other another `LongSummaryStatistics`
   * @throws NullPointerException if `other` is null
   */
  public void combine(LongSummaryStatistics other);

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
   * Returns the minimum value recorded, or `Long.MAX_VALUE` if no values have been recorded.
   * @return the minimum value, or `Long.MAX_VALUE` if none
   */
  public long getMin();

  /**
   * Returns the maximum value recorded, or `Long.MIN_VALUE` if no values have been recorded
   * @return the maximum value, or `Long.MIN_VALUE` if none
   */
  public long getMax();

  /**
   * Returns the arithmetic mean of values recorded, or zero if no values have been recorded.
   * @return The arithmetic mean of values, or zero if none
   */
  public double getAverage();

  /**
   * Returns a non-empty string representation of this object suitable for debugging.
   */
  public String toString();
}
