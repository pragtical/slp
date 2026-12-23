import javax.security.auth.login.CredentialException;

/**
 * A generic credential exception.
 */
public class CredentialException extends LoginException {

  /**
   * Constructs a CredentialException with no detail message.
   */
  public CredentialException();

  /**
   * Constructs a CredentialException with the specified detail message.
   * @param msg the detail message.
   */
  public CredentialException(String msg);
}
