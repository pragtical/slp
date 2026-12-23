import java.io.UncheckedIOException;

/**
 * Wraps an `IOException` with an unchecked exception.
 */
public class UncheckedIOException extends RuntimeException {

  /**
   * Constructs an instance of this class.
   * @param message the detail message, can be null
   * @param cause the `IOException`
   * @throws NullPointerException if the cause is `null`
   */
  public UncheckedIOException(String message, IOException cause);

  /**
   * Constructs an instance of this class.
   * @param cause the `IOException`
   * @throws NullPointerException if the cause is `null`
   */
  public UncheckedIOException(IOException cause);

  /**
   * Returns the cause of this exception.
   * @return the `IOException` which is the cause of this exception.
   */
  public IOException getCause();
}
