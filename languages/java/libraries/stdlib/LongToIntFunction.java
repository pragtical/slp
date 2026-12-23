import java.util.function.LongToIntFunction;

/**
 * Represents a function that accepts a long-valued argument and produces an int-valued result.
 */
public interface LongToIntFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public int applyAsInt(long value);
}
