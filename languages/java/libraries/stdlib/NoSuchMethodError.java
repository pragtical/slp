/**
 * Thrown if an application tries to call a specified method of a class (either static or instance), and that class no longer has a definition of that method.
 */
public class NoSuchMethodError extends IncompatibleClassChangeError {

  /**
   * Constructs a `NoSuchMethodError` with no detail message.
   */
  public NoSuchMethodError();

  /**
   * Constructs a `NoSuchMethodError` with the specified detail message.
   * @param s the detail message.
   */
  public NoSuchMethodError(String s);
}
