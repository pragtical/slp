import java.io.IOException;

/**
 * Signals that an I/O exception of some sort has occurred.
 */
public class IOException extends Exception {

  /**
   * Constructs an `IOException` with `null` as its error detail message.
   */
  public IOException();

  /**
   * Constructs an `IOException` with the specified detail message.
   * @param message The detail message (which is saved for later retrieval by the `#getMessage()` method)
   */
  public IOException(String message);

  /**
   * Constructs an `IOException` with the specified detail message and cause.
   * @param message The detail message (which is saved for later retrieval by the `#getMessage()` method)
   * @param cause The cause (which is saved for later retrieval by the `#getCause()` method). (A null value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public IOException(String message, Throwable cause);

  /**
   * Constructs an `IOException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause The cause (which is saved for later retrieval by the `#getCause()` method). (A null value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public IOException(Throwable cause);
}
