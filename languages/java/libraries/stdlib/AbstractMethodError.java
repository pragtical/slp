/**
 * Thrown when an application tries to call an abstract method.
 */
public class AbstractMethodError extends IncompatibleClassChangeError {

  /**
   * Constructs an `AbstractMethodError` with no detail message.
   */
  public AbstractMethodError();

  /**
   * Constructs an `AbstractMethodError` with the specified detail message.
   * @param s the detail message.
   */
  public AbstractMethodError(String s);
}
