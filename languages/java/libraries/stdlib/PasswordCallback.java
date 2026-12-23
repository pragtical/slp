import javax.security.auth.callback.PasswordCallback;

/**
 * Underlying security services instantiate and pass a `PasswordCallback` to the `handle` method of a `CallbackHandler` to retrieve password information.
 */
public class PasswordCallback extends Callback, Serializable {

  /**
   * Construct a `PasswordCallback` with a prompt and a boolean specifying whether the password should be displayed as it is being typed.
   * @param prompt the prompt used to request the password.
   * @param echoOn true if the password should be displayed as it is being typed.
   * @throws IllegalArgumentException if `prompt` is null or if `prompt` has a length of 0.
   */
  public PasswordCallback(String prompt, boolean echoOn);

  /**
   * Get the prompt.
   * @return the prompt.
   */
  public String getPrompt();

  /**
   * Return whether the password should be displayed as it is being typed.
   * @return the whether the password should be displayed as it is being typed.
   */
  public boolean isEchoOn();

  /**
   * Set the retrieved password.
   * @param password the retrieved password, which may be null.
   */
  public void setPassword(char[] password);

  /**
   * Get the retrieved password.
   * @return the retrieved password, which may be null.
   */
  public char[] getPassword();

  /**
   * Clear the retrieved password.
   */
  public void clearPassword();
}
