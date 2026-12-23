import javax.security.auth.login.CredentialNotFoundException;

/**
 * Signals that a credential was not found.
 */
public class CredentialNotFoundException extends CredentialException {

  /**
   * Constructs a CredentialNotFoundException with no detail message.
   */
  public CredentialNotFoundException();

  /**
   * Constructs a CredentialNotFoundException with the specified detail message.
   * @param msg the detail message.
   */
  public CredentialNotFoundException(String msg);
}
