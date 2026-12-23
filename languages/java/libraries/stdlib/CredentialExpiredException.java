import javax.security.auth.login.CredentialExpiredException;

/**
 * Signals that a `Credential` has expired.
 */
public class CredentialExpiredException extends CredentialException {

  /**
   * Constructs a CredentialExpiredException with no detail message.
   */
  public CredentialExpiredException();

  /**
   * Constructs a CredentialExpiredException with the specified detail message.
   * @param msg the detail message.
   */
  public CredentialExpiredException(String msg);
}
