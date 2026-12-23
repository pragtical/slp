import java.util.spi.LocaleServiceProvider;

/**
 * This is the super class of all the locale sensitive service provider interfaces (SPIs).
 */
public class LocaleServiceProvider {

  /**
   * {@return an array of all locales for which this locale service provider can provide localized objects or names}
   */
  public Locale[] getAvailableLocales();

  /**
   * Returns `true` if the given `locale` is supported by this locale service provider.
   * @param locale a `Locale` to be tested
   * @return `true` if the given `locale` is supported by this provider; `false` otherwise.
   * @throws NullPointerException if the given `locale` is `null`
   */
  public boolean isSupportedLocale(Locale locale);
}
