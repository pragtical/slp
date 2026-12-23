/**
 * Thrown to indicate that a method has been passed an illegal or inappropriate argument.
 */
public class IllegalArgumentException extends RuntimeException {

  /**
   * Constructs an `IllegalArgumentException` with no detail message.
   */
  public IllegalArgumentException();

  /**
   * Constructs an `IllegalArgumentException` with the specified detail message.
   * @param s the detail message.
   */
  public IllegalArgumentException(String s);

  /**
   * Constructs a new exception with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `Throwable#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public IllegalArgumentException(String message, Throwable cause);

  /**
   * Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public IllegalArgumentException(Throwable cause);
}
