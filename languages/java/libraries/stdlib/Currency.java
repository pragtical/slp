import java.util.Currency;

/**
 * Represents a currency.
 */
public class Currency extends Serializable {

  /**
   * Returns the `Currency` instance for the given currency code.
   * @param currencyCode the ISO 4217 code of the currency
   * @return the `Currency` instance for the given currency code
   * @throws NullPointerException if `currencyCode` is null
   * @throws IllegalArgumentException if `currencyCode` is not a supported ISO 4217 code.
   */
  public static Currency getInstance(String currencyCode);

  /**
   * Returns the `Currency` instance for the country of the given locale.
   * @param locale the locale for whose country a `Currency` instance is needed
   * @return the `Currency` instance for the country of the given locale, or `null`
   * @throws NullPointerException if `locale` is `null`
   * @throws IllegalArgumentException if the country of the given `locale` is not a supported ISO 3166 country code.
   */
  public static Currency getInstance(Locale locale);

  /**
   * Returns a set of available currencies.
   */
  public static Set<Currency> getAvailableCurrencies();

  /**
   * Returns a stream of available currencies.
   */
  public static Stream<Currency> availableCurrencies();

  /**
   * Gets the ISO 4217 currency code of this currency.
   * @return the ISO 4217 currency code of this currency.
   */
  public String getCurrencyCode();

  /**
   * Gets the symbol of this currency for the default `DISPLAY` locale.
   * @return the symbol of this currency for the default `DISPLAY` locale
   */
  public String getSymbol();

  /**
   * Gets the symbol of this currency for the specified locale.
   * @param locale the locale for which a display name for this currency is needed
   * @return the symbol of this currency for the specified locale
   * @throws NullPointerException if `locale` is null
   */
  public String getSymbol(Locale locale);

  /**
   * Gets the default number of fraction digits used with this currency.
   * @return the default number of fraction digits used with this currency
   */
  public int getDefaultFractionDigits();

  /**
   * Returns the ISO 4217 numeric code of this currency.
   * @return the ISO 4217 numeric code of this currency
   */
  public int getNumericCode();

  /**
   * Returns the 3 digit ISO 4217 numeric code of this currency as a `String`.
   * @return the 3 digit ISO 4217 numeric code of this currency as a `String`
   */
  public String getNumericCodeAsString();

  /**
   * Gets the name that is suitable for displaying this currency for the default `DISPLAY` locale.
   * @return the display name of this currency for the default `DISPLAY` locale
   */
  public String getDisplayName();

  /**
   * Gets the name that is suitable for displaying this currency for the specified locale.
   * @param locale the locale for which a display name for this currency is needed
   * @return the display name of this currency for the specified locale
   * @throws NullPointerException if `locale` is null
   */
  public String getDisplayName(Locale locale);

  /**
   * Returns the ISO 4217 currency code of this currency.
   * @return the ISO 4217 currency code of this currency
   */
  public String toString();
}
