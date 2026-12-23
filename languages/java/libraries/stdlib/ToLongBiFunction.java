import java.util.function.ToLongBiFunction;

/**
 * Represents a function that accepts two arguments and produces a long-valued result.
 */
public interface ToLongBiFunction {

  /**
   * Applies this function to the given arguments.
   * @param t the first function argument
   * @param u the second function argument
   * @return the function result
   */
  public long applyAsLong(T t, U u);
}
