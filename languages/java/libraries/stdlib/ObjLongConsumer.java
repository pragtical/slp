import java.util.function.ObjLongConsumer;

/**
 * Represents an operation that accepts an object-valued and a `long`-valued argument, and returns no result.
 */
public interface ObjLongConsumer {

  /**
   * Performs this operation on the given arguments.
   * @param t the first input argument
   * @param value the second input argument
   */
  public void accept(T t, long value);
}
