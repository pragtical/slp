import java.text.spi.BreakIteratorProvider;

/**
 * An abstract class for service providers that provide concrete implementations of the `BreakIterator` class.
 */
public class BreakIteratorProvider extends LocaleServiceProvider {

  /**
   * Returns a new `BreakIterator` instance for word breaks for the given locale.
   * @param locale the desired locale
   * @return A break iterator for word breaks
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public BreakIterator getWordInstance(Locale locale);

  /**
   * Returns a new `BreakIterator` instance for line breaks for the given locale.
   * @param locale the desired locale
   * @return A break iterator for line breaks
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public BreakIterator getLineInstance(Locale locale);

  /**
   * Returns a new `BreakIterator` instance for character breaks for the given locale.
   * @param locale the desired locale
   * @return A break iterator for character breaks
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public BreakIterator getCharacterInstance(Locale locale);

  /**
   * Returns a new `BreakIterator` instance for sentence breaks for the given locale.
   * @param locale the desired locale
   * @return A break iterator for sentence breaks
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public BreakIterator getSentenceInstance(Locale locale);
}
