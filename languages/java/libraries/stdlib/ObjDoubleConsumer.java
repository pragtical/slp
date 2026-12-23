import java.util.function.ObjDoubleConsumer;

/**
 * Represents an operation that accepts an object-valued and a `double`-valued argument, and returns no result.
 */
public interface ObjDoubleConsumer {

  /**
   * Performs this operation on the given arguments.
   * @param t the first input argument
   * @param value the second input argument
   */
  public void accept(T t, double value);
}
