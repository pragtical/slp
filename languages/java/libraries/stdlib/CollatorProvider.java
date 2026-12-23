import java.text.spi.CollatorProvider;

/**
 * An abstract class for service providers that provide concrete implementations of the `Collator` class.
 */
public class CollatorProvider extends LocaleServiceProvider {

  /**
   * Returns a new `Collator` instance for the specified locale.
   * @param locale the desired locale.
   * @return the `Collator` for the desired locale.
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public Collator getInstance(Locale locale);
}
