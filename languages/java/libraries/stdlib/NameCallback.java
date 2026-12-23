import javax.security.auth.callback.NameCallback;

/**
 * Underlying security services instantiate and pass a `NameCallback` to the `handle` method of a `CallbackHandler` to retrieve name information.
 */
public class NameCallback extends Callback, Serializable {

  /**
   * Construct a `NameCallback` with a prompt.
   * @param prompt the prompt used to request the name.
   * @throws IllegalArgumentException if `prompt` is null or if `prompt` has a length of 0.
   */
  public NameCallback(String prompt);

  /**
   * Construct a `NameCallback` with a prompt and default name.
   * @param prompt the prompt used to request the information.
   * @param defaultName the name to be used as the default name displayed with the prompt.
   * @throws IllegalArgumentException if `prompt` is null, if `prompt` has a length of 0, if `defaultName` is null, or if `defaultName` has a length of 0.
   */
  public NameCallback(String prompt, String defaultName);

  /**
   * Get the prompt.
   * @return the prompt.
   */
  public String getPrompt();

  /**
   * Get the default name.
   * @return the default name, or null if this `NameCallback` was not instantiated with a `defaultName`.
   */
  public String getDefaultName();

  /**
   * Set the retrieved name.
   * @param name the retrieved name (which may be null).
   */
  public void setName(String name);

  /**
   * Get the retrieved name.
   * @return the retrieved name (which may be null)
   */
  public String getName();
}
