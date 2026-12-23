import java.util.spi.CurrencyNameProvider;

/**
 * An abstract class for service providers that provide localized currency symbols and display names for the `Currency` class.
 */
public class CurrencyNameProvider extends LocaleServiceProvider {

  /**
   * Gets the symbol of the given currency code for the specified locale.
   * @param currencyCode the ISO 4217 currency code, which consists of three upper-case letters between 'A' (U+0041) and 'Z' (U+005A)
   * @param locale the desired locale
   * @return the symbol of the given currency code for the specified locale, or null if the symbol is not available for the locale
   * @throws NullPointerException if `currencyCode` or `locale` is null
   * @throws IllegalArgumentException if `currencyCode` is not in the form of three upper-case letters, or `locale` isn't one of the locales returned from `getAvailableLocales()`.
   */
  public String getSymbol(String currencyCode, Locale locale);

  /**
   * Returns a name for the currency that is appropriate for display to the user.
   * @param currencyCode the ISO 4217 currency code, which consists of three upper-case letters between 'A' (U+0041) and 'Z' (U+005A)
   * @param locale the desired locale
   * @return the name for the currency that is appropriate for display to the user, or null if the name is not available for the locale
   * @throws IllegalArgumentException if `currencyCode` is not in the form of three upper-case letters, or `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @throws NullPointerException if `currencyCode` or `locale` is `null`
   */
  public String getDisplayName(String currencyCode, Locale locale);
}
