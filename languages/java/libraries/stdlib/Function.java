import java.util.function.Function;

/**
 * Represents a function that accepts one argument and produces a result.
 */
public interface Function {

  /**
   * Applies this function to the given argument.
   * @param t the function argument
   * @return the function result
   */
  public R apply(T t);

  /**
   * Returns a composed function that first applies the `before` function to its input, and then applies this function to the result.
   * @param before the function to apply before this function is applied
   * @return a composed function that first applies the `before` function and then applies this function
   * @throws NullPointerException if before is null
   */
  public Function<V, R> compose(Function<? super V, ? extends T> before);

  /**
   * Returns a composed function that first applies this function to its input, and then applies the `after` function to the result.
   * @param after the function to apply after this function is applied
   * @return a composed function that first applies this function and then applies the `after` function
   * @throws NullPointerException if after is null
   */
  public Function<T, V> andThen(Function<? super R, ? extends V> after);

  /**
   * Returns a function that always returns its input argument.
   * @return a function that always returns its input argument
   */
  public static Function<T, T> identity();
}
