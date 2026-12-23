import java.net.PasswordAuthentication;

/**
 * The class PasswordAuthentication is a data holder that is used by Authenticator.
 */
public class PasswordAuthentication {

  /**
   * Creates a new `PasswordAuthentication` object from the given user name and password.
   * @param userName the user name
   * @param password the user's password
   */
  public PasswordAuthentication(String userName, char[] password);

  /**
   * Returns the user name.
   * @return the user name
   */
  public String getUserName();

  /**
   * Returns the user password.
   * @return the password
   */
  public char[] getPassword();
}
