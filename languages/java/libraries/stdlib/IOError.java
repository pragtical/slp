import java.io.IOError;

/**
 * Thrown when a serious I/O error has occurred.
 */
public class IOError extends Error {

  /**
   * Constructs a new instance of IOError with the specified cause.
   * @param cause The cause of this error, or `null` if the cause is not known
   */
  public IOError(Throwable cause);
}
