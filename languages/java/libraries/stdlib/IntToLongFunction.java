import java.util.function.IntToLongFunction;

/**
 * Represents a function that accepts an int-valued argument and produces a long-valued result.
 */
public interface IntToLongFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public long applyAsLong(int value);
}
