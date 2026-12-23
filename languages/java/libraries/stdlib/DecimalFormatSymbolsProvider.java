import java.text.spi.DecimalFormatSymbolsProvider;

/**
 * An abstract class for service providers that provide instances of the `DecimalFormatSymbols` class.
 */
public class DecimalFormatSymbolsProvider extends LocaleServiceProvider {

  /**
   * Returns a new `DecimalFormatSymbols` instance for the specified locale.
   * @param locale the desired locale
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @return a `DecimalFormatSymbols` instance.
   */
  public DecimalFormatSymbols getInstance(Locale locale);
}
