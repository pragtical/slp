import javax.security.auth.login.AccountLockedException;

/**
 * Signals that an account was locked.
 */
public class AccountLockedException extends AccountException {

  /**
   * Constructs a AccountLockedException with no detail message.
   */
  public AccountLockedException();

  /**
   * Constructs a AccountLockedException with the specified detail message.
   * @param msg the detail message.
   */
  public AccountLockedException(String msg);
}
