import javax.security.auth.login.AccountNotFoundException;

/**
 * Signals that an account was not found.
 */
public class AccountNotFoundException extends AccountException {

  /**
   * Constructs a AccountNotFoundException with no detail message.
   */
  public AccountNotFoundException();

  /**
   * Constructs a AccountNotFoundException with the specified detail message.
   * @param msg the detail message.
   */
  public AccountNotFoundException(String msg);
}
