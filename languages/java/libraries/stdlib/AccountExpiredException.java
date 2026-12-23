import javax.security.auth.login.AccountExpiredException;

/**
 * Signals that a user account has expired.
 */
public class AccountExpiredException extends AccountException {

  /**
   * Constructs a AccountExpiredException with no detail message.
   */
  public AccountExpiredException();

  /**
   * Constructs a AccountExpiredException with the specified detail message.
   * @param msg the detail message.
   */
  public AccountExpiredException(String msg);
}
