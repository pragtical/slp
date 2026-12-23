import javax.security.auth.login.LoginException;

/**
 * This is the basic login exception.
 */
public class LoginException extends GeneralSecurityException {

  /**
   * Constructs a LoginException with no detail message.
   */
  public LoginException();

  /**
   * Constructs a LoginException with the specified detail message.
   * @param msg the detail message.
   */
  public LoginException(String msg);
}
