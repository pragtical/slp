/**
 * Thrown when an incompatible class change has occurred to some class definition.
 */
public class IncompatibleClassChangeError extends LinkageError {

  /**
   * Constructs an `IncompatibleClassChangeError` with no detail message.
   */
  public IncompatibleClassChangeError();

  /**
   * Constructs an `IncompatibleClassChangeError` with the specified detail message.
   * @param s the detail message.
   */
  public IncompatibleClassChangeError(String s);
}
