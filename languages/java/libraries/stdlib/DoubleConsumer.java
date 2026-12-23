import java.util.function.DoubleConsumer;

/**
 * Represents an operation that accepts a single `double`-valued argument and returns no result.
 */
public interface DoubleConsumer {

  /**
   * Performs this operation on the given argument.
   * @param value the input argument
   */
  public void accept(double value);

  /**
   * Returns a composed `DoubleConsumer` that performs, in sequence, this operation followed by the `after` operation.
   * @param after the operation to perform after this operation
   * @return a composed `DoubleConsumer` that performs in sequence this operation followed by the `after` operation
   * @throws NullPointerException if `after` is null
   */
  public DoubleConsumer andThen(DoubleConsumer after);
}
