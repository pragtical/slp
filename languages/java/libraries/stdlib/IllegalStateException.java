/**
 * Signals that a method has been invoked at an illegal or inappropriate time.
 */
public class IllegalStateException extends RuntimeException {

  /**
   * Constructs an IllegalStateException with no detail message.
   */
  public IllegalStateException();

  /**
   * Constructs an IllegalStateException with the specified detail message.
   * @param s the String that contains a detailed message
   */
  public IllegalStateException(String s);

  /**
   * Constructs a new exception with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `Throwable#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public IllegalStateException(String message, Throwable cause);

  /**
   * Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public IllegalStateException(Throwable cause);
}
