import java.util.function.ToDoubleBiFunction;

/**
 * Represents a function that accepts two arguments and produces a double-valued result.
 */
public interface ToDoubleBiFunction {

  /**
   * Applies this function to the given arguments.
   * @param t the first function argument
   * @param u the second function argument
   * @return the function result
   */
  public double applyAsDouble(T t, U u);
}
