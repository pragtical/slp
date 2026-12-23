import java.util.function.IntConsumer;

/**
 * Represents an operation that accepts a single `int`-valued argument and returns no result.
 */
public interface IntConsumer {

  /**
   * Performs this operation on the given argument.
   * @param value the input argument
   */
  public void accept(int value);

  /**
   * Returns a composed `IntConsumer` that performs, in sequence, this operation followed by the `after` operation.
   * @param after the operation to perform after this operation
   * @return a composed `IntConsumer` that performs in sequence this operation followed by the `after` operation
   * @throws NullPointerException if `after` is null
   */
  public IntConsumer andThen(IntConsumer after);
}
