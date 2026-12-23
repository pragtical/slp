import java.util.concurrent.atomic.DoubleAccumulator;

/**
 * One or more variables that together maintain a running `double` value updated using a supplied function.
 */
public class DoubleAccumulator extends Striped64, Serializable {

  /**
   * Creates a new instance using the given accumulator function and identity element.
   * @param accumulatorFunction a side-effect-free function of two arguments
   * @param identity identity (initial value) for the accumulator function
   */
  public DoubleAccumulator(DoubleBinaryOperator accumulatorFunction, double identity);

  /**
   * Updates with the given value.
   * @param x the value
   */
  public void accumulate(double x);

  /**
   * Returns the current value.
   * @return the current value
   */
  public double get();

  /**
   * Resets variables maintaining updates to the identity value.
   */
  public void reset();

  /**
   * Equivalent in effect to `#get` followed by `#reset`.
   * @return the value before reset
   */
  public double getThenReset();

  /**
   * Returns the String representation of the current value.
   */
  public String toString();

  /**
   * Equivalent to `#get`.
   * @return the current value
   */
  public double doubleValue();

  /**
   * Returns the `current value` as a `long` after a narrowing primitive conversion.
   */
  public long longValue();

  /**
   * Returns the `current value` as an `int` after a narrowing primitive conversion.
   */
  public int intValue();

  /**
   * Returns the `current value` as a `float` after a narrowing primitive conversion.
   */
  public float floatValue();
}
