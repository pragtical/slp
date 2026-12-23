import java.text.spi.NumberFormatProvider;

/**
 * An abstract class for service providers that provide concrete implementations of the `NumberFormat` class.
 */
public class NumberFormatProvider extends LocaleServiceProvider {

  /**
   * Returns a new `NumberFormat` instance which formats monetary values for the specified locale.
   * @param locale the desired locale.
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @return a currency formatter
   */
  public NumberFormat getCurrencyInstance(Locale locale);

  /**
   * Returns a new `NumberFormat` instance which formats integer values for the specified locale.
   * @param locale the desired locale
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @return a number format for integer values
   */
  public NumberFormat getIntegerInstance(Locale locale);

  /**
   * Returns a new general-purpose `NumberFormat` instance for the specified locale.
   * @param locale the desired locale
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @return a general-purpose number formatter
   */
  public NumberFormat getNumberInstance(Locale locale);

  /**
   * Returns a new `NumberFormat` instance which formats percentage values for the specified locale.
   * @param locale the desired locale
   * @throws NullPointerException if `locale` is null
   * @throws IllegalArgumentException if `locale` isn't one of the locales returned from `getAvailableLocales()`.
   * @return a percent formatter
   */
  public NumberFormat getPercentInstance(Locale locale);

  /**
   * Returns a new `NumberFormat` instance which formats a number in its compact form for the specified `locale` and `formatStyle`.
   * @param locale the desired locale
   * @param formatStyle the style for formatting a number
   * @throws NullPointerException if `locale` or `formatStyle` is `null`
   * @throws IllegalArgumentException if `locale` is not one of the locales returned from `getAvailableLocales()`.
   * @throws UnsupportedOperationException if the implementation does not support this method
   * @return a compact number formatter
   */
  public NumberFormat getCompactNumberInstance(Locale locale, NumberFormat.Style formatStyle);
}
