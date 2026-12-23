import java.text.spi.DateFormatSymbolsProvider;

/**
 * An abstract class for service providers that provide instances of the `DateFormatSymbols` class.
 */
public class DateFormatSymbolsProvider extends LocaleServiceProvider {

  /**
   * Returns a new `DateFormatSymbols` instance for the specified locale.
   * @param locale the desired locale
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @return a `DateFormatSymbols` instance.
   */
  public DateFormatSymbols getInstance(Locale locale);
}
