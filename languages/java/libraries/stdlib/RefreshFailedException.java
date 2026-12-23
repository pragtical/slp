import javax.security.auth.RefreshFailedException;

/**
 * Signals that a `refresh` operation failed.
 */
public class RefreshFailedException extends Exception {

  /**
   * Constructs a RefreshFailedException with no detail message.
   */
  public RefreshFailedException();

  /**
   * Constructs a RefreshFailedException with the specified detail message.
   * @param msg the detail message.
   */
  public RefreshFailedException(String msg);
}
