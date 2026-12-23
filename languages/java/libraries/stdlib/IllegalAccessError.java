/**
 * Thrown if an application attempts to access or modify a field, or to call a method that it does not have access to.
 */
public class IllegalAccessError extends IncompatibleClassChangeError {

  /**
   * Constructs an `IllegalAccessError` with no detail message.
   */
  public IllegalAccessError();

  /**
   * Constructs an `IllegalAccessError` with the specified detail message.
   * @param s the detail message.
   */
  public IllegalAccessError(String s);
}
