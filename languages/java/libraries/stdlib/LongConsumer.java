import java.util.function.LongConsumer;

/**
 * Represents an operation that accepts a single `long`-valued argument and returns no result.
 */
public interface LongConsumer {

  /**
   * Performs this operation on the given argument.
   * @param value the input argument
   */
  public void accept(long value);

  /**
   * Returns a composed `LongConsumer` that performs, in sequence, this operation followed by the `after` operation.
   * @param after the operation to perform after this operation
   * @return a composed `LongConsumer` that performs in sequence this operation followed by the `after` operation
   * @throws NullPointerException if `after` is null
   */
  public LongConsumer andThen(LongConsumer after);
}
