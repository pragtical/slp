import javax.security.auth.callback.LanguageCallback;

/**
 * Underlying security services instantiate and pass a `LanguageCallback` to the `handle` method of a `CallbackHandler` to retrieve the `Locale` used for localizing text.
 */
public class LanguageCallback extends Callback, Serializable {

  /**
   * Construct a `LanguageCallback`.
   */
  public LanguageCallback();

  /**
   * Set the retrieved `Locale`.
   * @param locale the retrieved `Locale`.
   */
  public void setLocale(Locale locale);

  /**
   * Get the retrieved `Locale`.
   * @return the retrieved `Locale`, or null if no `Locale` could be retrieved.
   */
  public Locale getLocale();
}
