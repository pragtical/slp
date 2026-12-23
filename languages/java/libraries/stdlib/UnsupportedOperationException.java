/**
 * Thrown to indicate that the requested operation is not supported.
 */
public class UnsupportedOperationException extends RuntimeException {

  /**
   * Constructs a new `UnsupportedOperationException` with `null` as its detail message.
   */
  public UnsupportedOperationException();

  /**
   * Constructs a new `UnsupportedOperationException` with the specified detail message.
   * @param message the detail message
   */
  public UnsupportedOperationException(String message);

  /**
   * Constructs a new `UnsupportedOperationException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `Throwable#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public UnsupportedOperationException(String message, Throwable cause);

  /**
   * Constructs a new `UnsupportedOperationException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public UnsupportedOperationException(Throwable cause);
}
