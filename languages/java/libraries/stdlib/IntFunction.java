import java.util.function.IntFunction;

/**
 * Represents a function that accepts an int-valued argument and produces a result.
 */
public interface IntFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public R apply(int value);
}
