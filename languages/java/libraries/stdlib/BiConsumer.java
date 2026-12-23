import java.util.function.BiConsumer;

/**
 * Represents an operation that accepts two input arguments and returns no result.
 */
public interface BiConsumer {

  /**
   * Performs this operation on the given arguments.
   * @param t the first input argument
   * @param u the second input argument
   */
  public void accept(T t, U u);

  /**
   * Returns a composed `BiConsumer` that performs, in sequence, this operation followed by the `after` operation.
   * @param after the operation to perform after this operation
   * @return a composed `BiConsumer` that performs in sequence this operation followed by the `after` operation
   * @throws NullPointerException if `after` is null
   */
  public BiConsumer<T, U> andThen(BiConsumer<? super T, ? super U> after);
}
