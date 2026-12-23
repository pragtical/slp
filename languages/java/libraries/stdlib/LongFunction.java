import java.util.function.LongFunction;

/**
 * Represents a function that accepts a long-valued argument and produces a result.
 */
public interface LongFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public R apply(long value);
}
