/**
 * Thrown to indicate that a thread is not in an appropriate state for the requested operation.
 */
public class IllegalThreadStateException extends IllegalArgumentException {

  /**
   * Constructs an `IllegalThreadStateException` with no detail message.
   */
  public IllegalThreadStateException();

  /**
   * Constructs an `IllegalThreadStateException` with the specified detail message.
   * @param s the detail message.
   */
  public IllegalThreadStateException(String s);
}
