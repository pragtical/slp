import java.util.function.ObjIntConsumer;

/**
 * Represents an operation that accepts an object-valued and a `int`-valued argument, and returns no result.
 */
public interface ObjIntConsumer {

  /**
   * Performs this operation on the given arguments.
   * @param t the first input argument
   * @param value the second input argument
   */
  public void accept(T t, int value);
}
