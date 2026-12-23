import java.util.function.Consumer;

/**
 * Represents an operation that accepts a single input argument and returns no result.
 */
public interface Consumer {

  /**
   * Performs this operation on the given argument.
   * @param t the input argument
   */
  public void accept(T t);

  /**
   * Returns a composed `Consumer` that performs, in sequence, this operation followed by the `after` operation.
   * @param after the operation to perform after this operation
   * @return a composed `Consumer` that performs in sequence this operation followed by the `after` operation
   * @throws NullPointerException if `after` is null
   */
  public Consumer<T> andThen(Consumer<? super T> after);
}
