import javax.security.auth.login.AccountException;

/**
 * A generic account exception.
 */
public class AccountException extends LoginException {

  /**
   * Constructs a AccountException with no detail message.
   */
  public AccountException();

  /**
   * Constructs a AccountException with the specified detail message.
   * @param msg the detail message.
   */
  public AccountException(String msg);
}
