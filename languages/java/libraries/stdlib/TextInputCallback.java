import javax.security.auth.callback.TextInputCallback;

/**
 * Underlying security services instantiate and pass a `TextInputCallback` to the `handle` method of a `CallbackHandler` to retrieve generic text information.
 */
public class TextInputCallback extends Callback, Serializable {

  /**
   * Construct a `TextInputCallback` with a prompt.
   * @param prompt the prompt used to request the information.
   * @throws IllegalArgumentException if `prompt` is null or if `prompt` has a length of 0.
   */
  public TextInputCallback(String prompt);

  /**
   * Construct a `TextInputCallback` with a prompt and default input value.
   * @param prompt the prompt used to request the information.
   * @param defaultText the text to be used as the default text displayed with the prompt.
   * @throws IllegalArgumentException if `prompt` is null, if `prompt` has a length of 0, if `defaultText` is null or if `defaultText` has a length of 0.
   */
  public TextInputCallback(String prompt, String defaultText);

  /**
   * Get the prompt.
   * @return the prompt.
   */
  public String getPrompt();

  /**
   * Get the default text.
   * @return the default text, or null if this `TextInputCallback` was not instantiated with `defaultText`.
   */
  public String getDefaultText();

  /**
   * Set the retrieved text.
   * @param text the retrieved text, which may be null.
   */
  public void setText(String text);

  /**
   * Get the retrieved text.
   * @return the retrieved text, which may be null.
   */
  public String getText();
}
