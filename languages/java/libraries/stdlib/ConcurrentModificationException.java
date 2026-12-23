import java.util.ConcurrentModificationException;

/**
 * This exception may be thrown by methods that have detected concurrent modification of an object when such modification is not permissible.
 */
public class ConcurrentModificationException extends RuntimeException {

  /**
   * Constructs a ConcurrentModificationException with no detail message.
   */
  public ConcurrentModificationException();

  /**
   * Constructs a `ConcurrentModificationException` with the specified detail message.
   * @param message the detail message pertaining to this exception.
   */
  public ConcurrentModificationException(String message);

  /**
   * Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`.
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public ConcurrentModificationException(Throwable cause);

  /**
   * Constructs a new exception with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `Throwable#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public ConcurrentModificationException(String message, Throwable cause);
}
