/**
 * An `Error` is a subclass of `Throwable` that indicates serious problems that a reasonable application should not try to catch.
 */
public class Error extends Throwable {

  /**
   * Constructs a new error with `null` as its detail message.
   */
  public Error();

  /**
   * Constructs a new error with the specified detail message.
   * @param message the detail message. The detail message is saved for later retrieval by the `#getMessage()` method.
   */
  public Error(String message);

  /**
   * Constructs a new error with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public Error(String message, Throwable cause);

  /**
   * Constructs a new error with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public Error(Throwable cause);
}
