import java.text.DecimalFormatSymbols;

/**
 * This class represents the set of symbols (such as the decimal separator, the grouping separator, and so on) needed by `DecimalFormat` to format numbers.
 */
public class DecimalFormatSymbols extends Cloneable, Serializable {

  /**
   * Create a DecimalFormatSymbols object for the default `FORMAT` locale.
   */
  public DecimalFormatSymbols();

  /**
   * Create a DecimalFormatSymbols object for the given locale.
   * @param locale the desired locale
   * @throws NullPointerException if `locale` is null
   */
  public DecimalFormatSymbols(Locale locale);

  /**
   * Returns an array of all locales for which the `getInstance` methods of this class can return localized instances.
   * @return an array of locales for which localized `DecimalFormatSymbols` instances are available.
   */
  public static Locale[] getAvailableLocales();

  /**
   * Gets the `DecimalFormatSymbols` instance for the default locale.
   * @return a `DecimalFormatSymbols` instance.
   */
  public static DecimalFormatSymbols getInstance();

  /**
   * Gets the `DecimalFormatSymbols` instance for the specified locale.
   * @param locale the desired locale.
   * @return a `DecimalFormatSymbols` instance.
   * @throws NullPointerException if `locale` is null
   */
  public static DecimalFormatSymbols getInstance(Locale locale);

  /**
   * Returns locale used to create this instance.
   */
  public Locale getLocale();

  /**
   * Gets the character used for zero.
   * @return the character used for zero
   */
  public char getZeroDigit();

  /**
   * Sets the character used for zero.
   * @param zeroDigit the character used for zero
   */
  public void setZeroDigit(char zeroDigit);

  /**
   * Gets the character used for grouping separator.
   * @return the grouping separator
   */
  public char getGroupingSeparator();

  /**
   * Sets the character used for grouping separator.
   * @param groupingSeparator the grouping separator
   */
  public void setGroupingSeparator(char groupingSeparator);

  /**
   * Gets the character used for decimal sign.
   * @return the character used for decimal sign
   */
  public char getDecimalSeparator();

  /**
   * Sets the character used for decimal sign.
   * @param decimalSeparator the character used for decimal sign
   */
  public void setDecimalSeparator(char decimalSeparator);

  /**
   * Gets the character used for per mille sign.
   * @return the character used for per mille sign
   */
  public char getPerMill();

  /**
   * Sets the character used for per mille sign.
   * @param perMill the character used for per mille sign
   */
  public void setPerMill(char perMill);

  /**
   * Gets the character used for percent sign.
   * @return the character used for percent sign
   */
  public char getPercent();

  /**
   * Sets the character used for percent sign.
   * @param percent the character used for percent sign
   */
  public void setPercent(char percent);

  /**
   * Gets the character used for a digit in a pattern.
   * @return the character used for a digit in a pattern
   */
  public char getDigit();

  /**
   * Sets the character used for a digit in a pattern.
   * @param digit the character used for a digit in a pattern
   */
  public void setDigit(char digit);

  /**
   * Gets the character used to separate positive and negative subpatterns in a pattern.
   * @return the pattern separator
   */
  public char getPatternSeparator();

  /**
   * Sets the character used to separate positive and negative subpatterns in a pattern.
   * @param patternSeparator the pattern separator
   */
  public void setPatternSeparator(char patternSeparator);

  /**
   * Gets the string used to represent infinity.
   * @return the string representing infinity
   */
  public String getInfinity();

  /**
   * Sets the string used to represent infinity.
   * @param infinity the string representing infinity
   * @throws NullPointerException if `infinity` is `null`
   */
  public void setInfinity(String infinity);

  /**
   * Gets the string used to represent "not a number".
   * @return the string representing "not a number"
   */
  public String getNaN();

  /**
   * Sets the string used to represent "not a number".
   * @param NaN the string representing "not a number"
   * @throws NullPointerException if `NaN` is `null`
   */
  public void setNaN(String NaN);

  /**
   * Gets the character used to represent minus sign.
   * @return the character representing minus sign
   */
  public char getMinusSign();

  /**
   * Sets the character used to represent minus sign.
   * @param minusSign the character representing minus sign
   */
  public void setMinusSign(char minusSign);

  /**
   * Returns the currency symbol for the currency of these DecimalFormatSymbols in their locale.
   * @return the currency symbol
   */
  public String getCurrencySymbol();

  /**
   * Sets the currency symbol for the currency of this `DecimalFormatSymbols` in their locale.
   * @param currency the currency symbol
   * @throws NullPointerException if `currency` is `null`
   */
  public void setCurrencySymbol(String currency);

  /**
   * Returns the ISO 4217 currency code of the currency of these DecimalFormatSymbols.
   * @return the currency code
   */
  public String getInternationalCurrencySymbol();

  /**
   * Sets the ISO 4217 currency code of the currency of these DecimalFormatSymbols.
   * @param currencyCode the currency code
   * @throws NullPointerException if `currencyCode` is `null`
   */
  public void setInternationalCurrencySymbol(String currencyCode);

  /**
   * Returns the `Currency` of this `DecimalFormatSymbols`.
   */
  public Currency getCurrency();

  /**
   * Sets the currency of this `DecimalFormatSymbols`.
   * @param currency the new currency to be used
   * @throws NullPointerException if `currency` is null
   */
  public void setCurrency(Currency currency);

  /**
   * Returns the monetary decimal separator.
   * @return the monetary decimal separator
   */
  public char getMonetaryDecimalSeparator();

  /**
   * Sets the monetary decimal separator.
   * @param sep the monetary decimal separator
   */
  public void setMonetaryDecimalSeparator(char sep);

  /**
   * Returns the string used to separate the mantissa from the exponent.
   * @return the exponent separator string
   */
  public String getExponentSeparator();

  /**
   * Sets the string used to separate the mantissa from the exponent.
   * @param exp the exponent separator string
   * @throws NullPointerException if `exp` is null
   */
  public void setExponentSeparator(String exp);

  /**
   * Gets the character used for grouping separator for currencies.
   * @return the monetary grouping separator
   */
  public char getMonetaryGroupingSeparator();

  /**
   * Sets the character used for grouping separator for currencies.
   * @param monetaryGroupingSeparator the monetary grouping separator
   */
  public void setMonetaryGroupingSeparator(char monetaryGroupingSeparator);

  /**
   * Standard override.
   */
  public Object clone();

  /**
   * Compares the specified object with this `DecimalFormatSymbols` for equality.
   * @param obj object to be compared for equality
   * @return `true` if the specified object is equal to this `DecimalFormatSymbols`
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code for this `DecimalFormatSymbols`.
   */
  public int hashCode();
}
