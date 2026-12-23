import java.util.concurrent.atomic.DoubleAdder;

/**
 * One or more variables that together maintain an initially zero `double` sum.
 */
public class DoubleAdder extends Striped64, Serializable {

  /**
   * Creates a new adder with initial sum of zero.
   */
  public DoubleAdder();

  /**
   * Adds the given value.
   * @param x the value to add
   */
  public void add(double x);

  /**
   * Returns the current sum.
   * @return the sum
   */
  public double sum();

  /**
   * Resets variables maintaining the sum to zero.
   */
  public void reset();

  /**
   * Equivalent in effect to `#sum` followed by `#reset`.
   * @return the sum
   */
  public double sumThenReset();

  /**
   * Returns the String representation of the `#sum`.
   * @return the String representation of the `#sum`
   */
  public String toString();

  /**
   * Equivalent to `#sum`.
   * @return the sum
   */
  public double doubleValue();

  /**
   * Returns the `#sum` as a `long` after a narrowing primitive conversion.
   */
  public long longValue();

  /**
   * Returns the `#sum` as an `int` after a narrowing primitive conversion.
   */
  public int intValue();

  /**
   * Returns the `#sum` as a `float` after a narrowing primitive conversion.
   */
  public float floatValue();
}
