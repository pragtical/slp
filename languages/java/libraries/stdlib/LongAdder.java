import java.util.concurrent.atomic.LongAdder;

/**
 * One or more variables that together maintain an initially zero `long` sum.
 */
public class LongAdder extends Striped64, Serializable {

  /**
   * Creates a new adder with initial sum of zero.
   */
  public LongAdder();

  /**
   * Adds the given value.
   * @param x the value to add
   */
  public void add(long x);

  /**
   * Equivalent to `add(1)`.
   */
  public void increment();

  /**
   * Equivalent to `add(-1)`.
   */
  public void decrement();

  /**
   * Returns the current sum.
   * @return the sum
   */
  public long sum();

  /**
   * Resets variables maintaining the sum to zero.
   */
  public void reset();

  /**
   * Equivalent in effect to `#sum` followed by `#reset`.
   * @return the sum
   */
  public long sumThenReset();

  /**
   * Returns the String representation of the `#sum`.
   * @return the String representation of the `#sum`
   */
  public String toString();

  /**
   * Equivalent to `#sum`.
   * @return the sum
   */
  public long longValue();

  /**
   * Returns the `#sum` as an `int` after a narrowing primitive conversion.
   */
  public int intValue();

  /**
   * Returns the `#sum` as a `float` after a widening primitive conversion.
   */
  public float floatValue();

  /**
   * Returns the `#sum` as a `double` after a widening primitive conversion.
   */
  public double doubleValue();
}
