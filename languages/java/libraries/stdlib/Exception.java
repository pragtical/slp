/**
 * The class `Exception` and its subclasses are a form of `Throwable` that indicates conditions that a reasonable application might want to catch.
 */
public class Exception extends Throwable {

  /**
   * Constructs a new exception with `null` as its detail message.
   */
  public Exception();

  /**
   * Constructs a new exception with the specified detail message.
   * @param message the detail message. The detail message is saved for later retrieval by the `#getMessage()` method.
   */
  public Exception(String message);

  /**
   * Constructs a new exception with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public Exception(String message, Throwable cause);

  /**
   * Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public Exception(Throwable cause);
}
