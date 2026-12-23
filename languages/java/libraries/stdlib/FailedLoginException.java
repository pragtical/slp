import javax.security.auth.login.FailedLoginException;

/**
 * Signals that user authentication failed.
 */
public class FailedLoginException extends LoginException {

  /**
   * Constructs a FailedLoginException with no detail message.
   */
  public FailedLoginException();

  /**
   * Constructs a FailedLoginException with the specified detail message.
   * @param msg the detail message.
   */
  public FailedLoginException(String msg);
}
