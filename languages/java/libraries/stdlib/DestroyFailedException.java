import javax.security.auth.DestroyFailedException;

/**
 * Signals that a `destroy` operation failed.
 */
public class DestroyFailedException extends Exception {

  /**
   * Constructs a DestroyFailedException with no detail message.
   */
  public DestroyFailedException();

  /**
   * Constructs a DestroyFailedException with the specified detail message.
   * @param msg the detail message.
   */
  public DestroyFailedException(String msg);
}
