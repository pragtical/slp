import java.util.function.ToIntBiFunction;

/**
 * Represents a function that accepts two arguments and produces an int-valued result.
 */
public interface ToIntBiFunction {

  /**
   * Applies this function to the given arguments.
   * @param t the first function argument
   * @param u the second function argument
   * @return the function result
   */
  public int applyAsInt(T t, U u);
}
