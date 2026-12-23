import java.time.format.DecimalStyle;

/**
 * Localized decimal style used in date and time formatting.
 */
public class DecimalStyle {

  /**
   * The standard set of non-localized decimal style symbols.
   */
  public static final DecimalStyle STANDARD;

  /**
   * Lists all the locales that are supported.
   * @return a Set of Locales for which localization is supported
   */
  public static Set<Locale> getAvailableLocales();

  /**
   * Obtains the DecimalStyle for the default `FORMAT` locale.
   * @return the decimal style, not null
   */
  public static DecimalStyle ofDefaultLocale();

  /**
   * Obtains the DecimalStyle for the specified locale.
   * @param locale the locale, not null
   * @return the decimal style, not null
   */
  public static DecimalStyle of(Locale locale);

  /**
   * Gets the character that represents zero.
   * @return the character for zero
   */
  public char getZeroDigit();

  /**
   * Returns a copy of the info with a new character that represents zero.
   * @param zeroDigit the character for zero
   * @return a copy with a new character that represents zero, not null
   */
  public DecimalStyle withZeroDigit(char zeroDigit);

  /**
   * Gets the character that represents the positive sign.
   * @return the character for the positive sign
   */
  public char getPositiveSign();

  /**
   * Returns a copy of the info with a new character that represents the positive sign.
   * @param positiveSign the character for the positive sign
   * @return a copy with a new character that represents the positive sign, not null
   */
  public DecimalStyle withPositiveSign(char positiveSign);

  /**
   * Gets the character that represents the negative sign.
   * @return the character for the negative sign
   */
  public char getNegativeSign();

  /**
   * Returns a copy of the info with a new character that represents the negative sign.
   * @param negativeSign the character for the negative sign
   * @return a copy with a new character that represents the negative sign, not null
   */
  public DecimalStyle withNegativeSign(char negativeSign);

  /**
   * Gets the character that represents the decimal point.
   * @return the character for the decimal point
   */
  public char getDecimalSeparator();

  /**
   * Returns a copy of the info with a new character that represents the decimal point.
   * @param decimalSeparator the character for the decimal point
   * @return a copy with a new character that represents the decimal point, not null
   */
  public DecimalStyle withDecimalSeparator(char decimalSeparator);

  /**
   * Checks if this DecimalStyle is equal to another DecimalStyle.
   * @param obj the object to check, null returns false
   * @return true if this is equal to the other date
   */
  public boolean equals(Object obj);

  /**
   * A hash code for this DecimalStyle.
   * @return a suitable hash code
   */
  public int hashCode();

  /**
   * Returns a string describing this DecimalStyle.
   * @return a string description, not null
   */
  public String toString();
}
