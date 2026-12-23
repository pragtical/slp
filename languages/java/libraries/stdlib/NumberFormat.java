import java.text.NumberFormat;

/**
 * `NumberFormat` is the abstract base class for all number formats.
 */
public class NumberFormat extends Format {

  /**
   * Field constant used to construct a FieldPosition object.
   */
  public static final int INTEGER_FIELD;

  /**
   * Field constant used to construct a FieldPosition object.
   */
  public static final int FRACTION_FIELD;

  /**
   * Formats a number and appends the resulting text to the given string buffer.
   * @param number the number to format
   * @param toAppendTo the `StringBuffer` to which the formatted text is to be appended
   * @return the value passed in as `toAppendTo`
   * @throws IllegalArgumentException if `number` is null or not an instance of `Number`.
   * @throws NullPointerException if `toAppendTo` or `pos` is null
   * @throws ArithmeticException if rounding is needed with rounding mode being set to RoundingMode.UNNECESSARY
   */
  public StringBuffer format(Object number, StringBuffer toAppendTo, FieldPosition pos);

  /**
   * {@inheritDoc Format}
   * @param source the `String` to parse
   * @param pos A `ParsePosition` object with index and error index information as described above.
   * @return A `Number` parsed from the string. In case of error, returns null.
   * @throws NullPointerException if `source` or `pos` is null.
   */
  public Object parseObject(String source, ParsePosition pos);

  /**
   * Specialization of format.
   * @param number the double number to format
   * @return the formatted String
   * @throws ArithmeticException if rounding is needed with rounding mode being set to RoundingMode.UNNECESSARY
   */
  public String format(double number);

  /**
   * Specialization of format.
   * @param number the long number to format
   * @return the formatted String
   * @throws ArithmeticException if rounding is needed with rounding mode being set to RoundingMode.UNNECESSARY
   */
  public String format(long number);

  /**
   * Specialization of format.
   * @param number the double number to format
   * @param toAppendTo the StringBuffer to which the formatted text is to be appended
   * @return the formatted StringBuffer
   * @throws ArithmeticException if rounding is needed with rounding mode being set to RoundingMode.UNNECESSARY
   */
  public StringBuffer format(double number, StringBuffer toAppendTo, FieldPosition pos);

  /**
   * Specialization of format.
   * @param number the long number to format
   * @param toAppendTo the StringBuffer to which the formatted text is to be appended
   * @return the formatted StringBuffer
   * @throws ArithmeticException if rounding is needed with rounding mode being set to RoundingMode.UNNECESSARY
   */
  public StringBuffer format(long number, StringBuffer toAppendTo, FieldPosition pos);

  /**
   * Parses text from the beginning of the given string to produce a `Number`.
   * @param source the `String` to parse
   * @param parsePosition A `ParsePosition` object with index and error index information as described above.
   * @return A `Number` parsed from the string. In case of failure, returns `null`.
   * @throws NullPointerException if `source` or `ParsePosition` is `null`.
   */
  public Number parse(String source, ParsePosition parsePosition);

  /**
   * Parses text from the beginning of the given string to produce a `Number`.
   * @param source A `String`, to be parsed from the beginning.
   * @return A `Number` parsed from the string.
   * @throws ParseException if parsing fails
   * @throws NullPointerException if `source` is `null`.
   */
  public Number parse(String source);

  /**
   * Returns `true` if this format will parse numbers as integers only.
   * @return `true` if numbers should be parsed as integers only; `false` otherwise
   */
  public boolean isParseIntegerOnly();

  /**
   * Sets whether or not numbers should be parsed as integers only.
   * @param value `true` if numbers should be parsed as integers only; `false` otherwise
   */
  public void setParseIntegerOnly(boolean value);

  /**
   * {@return `true` if this format will parse numbers strictly; `false` otherwise}
   * @throws UnsupportedOperationException if the implementation of this method does not support this operation
   */
  public boolean isStrict();

  /**
   * Change the leniency value for parsing.
   * @param strict `true` if parsing should be done strictly; `false` otherwise
   * @throws UnsupportedOperationException if the implementation of this method does not support this operation
   */
  public void setStrict(boolean strict);

  /**
   * Returns a general-purpose number format for the current default `FORMAT` locale.
   * @return the `NumberFormat` instance for general-purpose number formatting
   */
  public static NumberFormat getInstance();

  /**
   * Returns a general-purpose number format for the specified locale.
   * @param inLocale the desired locale
   * @return the `NumberFormat` instance for general-purpose number formatting
   */
  public static NumberFormat getInstance(Locale inLocale);

  /**
   * Returns a general-purpose number format for the current default `FORMAT` locale.
   * @return the `NumberFormat` instance for general-purpose number formatting
   */
  public static NumberFormat getNumberInstance();

  /**
   * Returns a general-purpose number format for the specified locale.
   * @param inLocale the desired locale
   * @return the `NumberFormat` instance for general-purpose number formatting
   */
  public static NumberFormat getNumberInstance(Locale inLocale);

  /**
   * Returns an integer number format for the current default `FORMAT` locale.
   * @return a number format for integer values
   */
  public static NumberFormat getIntegerInstance();

  /**
   * Returns an integer number format for the specified locale.
   * @param inLocale the desired locale
   * @return a number format for integer values
   */
  public static NumberFormat getIntegerInstance(Locale inLocale);

  /**
   * Returns a currency format for the current default `FORMAT` locale.
   * @return the `NumberFormat` instance for currency formatting
   */
  public static NumberFormat getCurrencyInstance();

  /**
   * Returns a currency format for the specified locale.
   * @param inLocale the desired locale
   * @return the `NumberFormat` instance for currency formatting
   */
  public static NumberFormat getCurrencyInstance(Locale inLocale);

  /**
   * Returns a percentage format for the current default `FORMAT` locale.
   * @return the `NumberFormat` instance for percentage formatting
   */
  public static NumberFormat getPercentInstance();

  /**
   * Returns a percentage format for the specified locale.
   * @param inLocale the desired locale
   * @return the `NumberFormat` instance for percentage formatting
   */
  public static NumberFormat getPercentInstance(Locale inLocale);

  /**
   * Returns a compact number format for the default `FORMAT` locale with `"SHORT"` format style.
   * @return A `NumberFormat` instance for compact number formatting
   */
  public static NumberFormat getCompactNumberInstance();

  /**
   * Returns a compact number format for the specified `locale` and `formatStyle`.
   * @param locale the desired locale
   * @param formatStyle the style for formatting a number
   * @return A `NumberFormat` instance for compact number formatting
   * @throws NullPointerException if `locale` or `formatStyle` is `null`
   */
  public static NumberFormat getCompactNumberInstance(Locale locale, NumberFormat.Style formatStyle);

  /**
   * Returns an array of all locales for which the `get*Instance` methods of this class can return localized instances.
   * @return An array of locales for which localized `NumberFormat` instances are available.
   */
  public static Locale[] getAvailableLocales();

  /**
   * Returns the hash code for this `NumberFormat`.
   */
  public int hashCode();

  /**
   * Compares the specified object with this `NumberFormat` for equality.
   * @param obj object to be compared for equality
   * @return `true` if the specified object is equal to this `NumberFormat`
   */
  public boolean equals(Object obj);

  /**
   * Overrides Cloneable.
   */
  public Object clone();

  /**
   * Returns true if grouping is used in this format.
   * @return `true` if grouping is used; `false` otherwise
   */
  public boolean isGroupingUsed();

  /**
   * Set whether or not grouping will be used in this format.
   * @param newValue `true` if grouping is used; `false` otherwise
   */
  public void setGroupingUsed(boolean newValue);

  /**
   * Returns the maximum number of digits allowed in the integer portion of a number during formatting.
   * @return the maximum number of digits
   */
  public int getMaximumIntegerDigits();

  /**
   * Sets the maximum number of digits allowed in the integer portion of a number during formatting.
   * @param newValue the maximum number of integer digits to be shown. The concrete subclass may enforce an upper limit to this value appropriate to the numeric type being formatted.
   */
  public void setMaximumIntegerDigits(int newValue);

  /**
   * Returns the minimum number of digits allowed in the integer portion of a number during formatting.
   * @return the minimum number of digits
   */
  public int getMinimumIntegerDigits();

  /**
   * Sets the minimum number of digits allowed in the integer portion of a number during formatting.
   * @param newValue the minimum number of integer digits to be shown. The concrete subclass may enforce an upper limit to this value appropriate to the numeric type being formatted.
   */
  public void setMinimumIntegerDigits(int newValue);

  /**
   * Returns the maximum number of digits allowed in the fraction portion of a number during formatting.
   * @return the maximum number of digits.
   */
  public int getMaximumFractionDigits();

  /**
   * Sets the maximum number of digits allowed in the fraction portion of a number during formatting.
   * @param newValue the maximum number of fraction digits to be shown. The concrete subclass may enforce an upper limit to this value appropriate to the numeric type being formatted.
   */
  public void setMaximumFractionDigits(int newValue);

  /**
   * Returns the minimum number of digits allowed in the fraction portion of a number during formatting.
   * @return the minimum number of digits
   */
  public int getMinimumFractionDigits();

  /**
   * Sets the minimum number of digits allowed in the fraction portion of a number during formatting.
   * @param newValue the minimum number of fraction digits to be shown. The concrete subclass may enforce an upper limit to this value appropriate to the numeric type being formatted.
   */
  public void setMinimumFractionDigits(int newValue);

  /**
   * Gets the currency used by this number format when formatting currency values.
   * @return the currency used by this number format, or `null`
   * @throws UnsupportedOperationException if the implementation of this method does not support this operation
   */
  public Currency getCurrency();

  /**
   * Sets the currency used by this number format when formatting currency values.
   * @param currency the new currency to be used by this number format
   * @throws NullPointerException if `currency` is `null`
   * @throws UnsupportedOperationException if the implementation of this method does not support this operation
   */
  public void setCurrency(Currency currency);

  /**
   * Gets the `java.math.RoundingMode` used in this NumberFormat.
   * @return The `RoundingMode` used for this NumberFormat.
   * @throws UnsupportedOperationException if the implementation of this method does not support this operation
   */
  public RoundingMode getRoundingMode();

  /**
   * Sets the `java.math.RoundingMode` used in this NumberFormat.
   * @throws NullPointerException if `roundingMode` is `null`
   * @throws UnsupportedOperationException if the implementation of this method does not support this operation
   * @param roundingMode The `RoundingMode` to be used
   */
  public void setRoundingMode(RoundingMode roundingMode);
}
