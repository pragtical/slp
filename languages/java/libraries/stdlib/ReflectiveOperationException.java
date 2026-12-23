/**
 * Common superclass of exceptions thrown by reflective operations in core reflection.
 */
public class ReflectiveOperationException extends Exception {

  /**
   * Constructs a new exception with `null` as its detail message.
   */
  public ReflectiveOperationException();

  /**
   * Constructs a new exception with the specified detail message.
   * @param message the detail message. The detail message is saved for later retrieval by the `#getMessage()` method.
   */
  public ReflectiveOperationException(String message);

  /**
   * Constructs a new exception with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public ReflectiveOperationException(String message, Throwable cause);

  /**
   * Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public ReflectiveOperationException(Throwable cause);
}
