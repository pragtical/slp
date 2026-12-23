/**
 * Thrown when an application attempts to use `null` in a case where an object is required.
 */
public class NullPointerException extends RuntimeException {

  /**
   * Constructs a `NullPointerException` with no detail message.
   */
  public NullPointerException();

  /**
   * Constructs a `NullPointerException` with the specified detail message.
   * @param s the detail message.
   */
  public NullPointerException(String s);

  /**
   * Fills in the execution stack trace.
   * @return a reference to this `Throwable` instance.
   */
  public Throwable fillInStackTrace();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string, which may be `null`.
   */
  public String getMessage();
}
