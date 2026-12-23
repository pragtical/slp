import java.util.function.BiFunction;

/**
 * Represents a function that accepts two arguments and produces a result.
 */
public interface BiFunction {

  /**
   * Applies this function to the given arguments.
   * @param t the first function argument
   * @param u the second function argument
   * @return the function result
   */
  public R apply(T t, U u);

  /**
   * Returns a composed function that first applies this function to its input, and then applies the `after` function to the result.
   * @param after the function to apply after this function is applied
   * @return a composed function that first applies this function and then applies the `after` function
   * @throws NullPointerException if after is null
   */
  public BiFunction<T, U, V> andThen(Function<? super R, ? extends V> after);
}
