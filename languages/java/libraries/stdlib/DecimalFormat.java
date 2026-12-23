import java.text.DecimalFormat;

/**
 * `DecimalFormat` is a concrete subclass of `NumberFormat` that formats decimal numbers in a localized manner.
 */
public class DecimalFormat extends NumberFormat {

  /**
   * Creates a DecimalFormat using the default pattern and symbols for the default `FORMAT` locale.
   */
  public DecimalFormat();

  /**
   * Creates a DecimalFormat using the given pattern and the symbols for the default `FORMAT` locale.
   * @param pattern a non-localized pattern string.
   * @throws NullPointerException if `pattern` is null
   * @throws IllegalArgumentException if the given pattern is invalid.
   */
  public DecimalFormat(String pattern);

  /**
   * Creates a DecimalFormat using the given pattern and symbols.
   * @param pattern a non-localized pattern string
   * @param symbols the set of symbols to be used
   * @throws NullPointerException if any of the given arguments is null
   * @throws IllegalArgumentException if the given pattern is invalid
   */
  public DecimalFormat(String pattern, DecimalFormatSymbols symbols);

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
   * Formats a double to produce a string.
   * @param number The double to format
   * @param result where the text is to be appended
   * @throws NullPointerException if `result` or `fieldPosition` is `null`
   * @throws ArithmeticException if rounding is needed with rounding mode being set to RoundingMode.UNNECESSARY
   * @return The formatted number string
   */
  public StringBuffer format(double number, StringBuffer result, FieldPosition fieldPosition);

  /**
   * Format a long to produce a string.
   * @param number The long to format
   * @param result where the text is to be appended
   * @throws NullPointerException if `result` or `fieldPosition` is `null`
   * @throws ArithmeticException if rounding is needed with rounding mode being set to RoundingMode.UNNECESSARY
   * @return The formatted number string
   */
  public StringBuffer format(long number, StringBuffer result, FieldPosition fieldPosition);

  /**
   * Formats an Object producing an `AttributedCharacterIterator`.
   * @throws NullPointerException if obj is null.
   * @throws IllegalArgumentException when the Format cannot format the given object.
   * @throws ArithmeticException if rounding is needed with rounding mode being set to RoundingMode.UNNECESSARY
   * @param obj The object to format
   * @return AttributedCharacterIterator describing the formatted value.
   */
  public AttributedCharacterIterator formatToCharacterIterator(Object obj);

  /**
   * {@inheritDoc NumberFormat}
   * @param text the string to be parsed
   * @param pos A `ParsePosition` object with index and error index information as described above.
   * @return the parsed value, or `null` if the parse fails
   * @throws NullPointerException if `text` or `pos` is null.
   */
  public Number parse(String text, ParsePosition pos);

  /**
   * Returns a copy of the decimal format symbols, which is generally not changed by the programmer or user.
   * @return a copy of the desired DecimalFormatSymbols
   */
  public DecimalFormatSymbols getDecimalFormatSymbols();

  /**
   * Sets the decimal format symbols, which is generally not changed by the programmer or user.
   * @param newSymbols desired DecimalFormatSymbols
   */
  public void setDecimalFormatSymbols(DecimalFormatSymbols newSymbols);

  /**
   * Get the positive prefix.
   * @return the positive prefix
   */
  public String getPositivePrefix();

  /**
   * Set the positive prefix.
   * @param newValue the new positive prefix. Non-null.
   * @throws NullPointerException if `newValue` is `null`
   */
  public void setPositivePrefix(String newValue);

  /**
   * Get the negative prefix.
   * @return the negative prefix
   */
  public String getNegativePrefix();

  /**
   * Set the negative prefix.
   * @param newValue the new negative prefix. Non-null.
   * @throws NullPointerException if `newValue` is `null`
   */
  public void setNegativePrefix(String newValue);

  /**
   * Get the positive suffix.
   * @return the positive suffix
   */
  public String getPositiveSuffix();

  /**
   * Set the positive suffix.
   * @param newValue the new positive suffix. Non-null.
   * @throws NullPointerException if `newValue` is `null`
   */
  public void setPositiveSuffix(String newValue);

  /**
   * Get the negative suffix.
   * @return the negative suffix
   */
  public String getNegativeSuffix();

  /**
   * Set the negative suffix.
   * @param newValue the new negative suffix. Non-null.
   * @throws NullPointerException if `newValue` is `null`
   */
  public void setNegativeSuffix(String newValue);

  /**
   * Gets the multiplier for use in percent, per mille, and similar formats.
   * @return the multiplier
   */
  public int getMultiplier();

  /**
   * Sets the multiplier for use in percent, per mille, and similar formats.
   * @param newValue the new multiplier
   */
  public void setMultiplier(int newValue);

  /**
   * Set whether or not grouping will be used in this format.
   * @param newValue `true` if grouping is used; `false` otherwise
   */
  public void setGroupingUsed(boolean newValue);

  /**
   * Return the grouping size.
   * @return the grouping size
   */
  public int getGroupingSize();

  /**
   * Set the grouping size.
   * @param newValue the new grouping size
   * @throws IllegalArgumentException if `newValue` is negative or greater than `Byte.MAX_VALUE`
   */
  public void setGroupingSize(int newValue);

  /**
   * Allows you to get the behavior of the decimal separator with integers.
   * @return `true` if the decimal separator is always shown; `false` otherwise
   */
  public boolean isDecimalSeparatorAlwaysShown();

  /**
   * Allows you to set the behavior of the decimal separator with integers.
   * @param newValue `true` if the decimal separator is always shown; `false` otherwise
   */
  public void setDecimalSeparatorAlwaysShown(boolean newValue);

  /**
   * {@inheritDoc NumberFormat}
   */
  public boolean isStrict();

  /**
   * {@inheritDoc NumberFormat}
   */
  public void setStrict(boolean strict);

  /**
   * Returns whether the `#parse(java.lang.String, java.text.ParsePosition)` method returns `BigDecimal`.
   * @return `true` if the parse method returns BigDecimal; `false` otherwise
   */
  public boolean isParseBigDecimal();

  /**
   * Sets whether the `#parse(java.lang.String, java.text.ParsePosition)` method returns `BigDecimal`.
   * @param newValue `true` if the parse method returns BigDecimal; `false` otherwise
   */
  public void setParseBigDecimal(boolean newValue);

  /**
   * Standard override; no change in semantics.
   */
  public Object clone();

  /**
   * Compares the specified object with this `DecimalFormat` for equality.
   * @param obj object to be compared for equality
   * @return `true` if the specified object is equal to this `DecimalFormat`
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code for this `DecimalFormat`.
   */
  public int hashCode();

  /**
   * Returns a string identifying this `DecimalFormat`, for debugging.
   */
  public String toString();

  /**
   * Synthesizes a pattern string that represents the current state of this Format object.
   * @return a pattern string
   */
  public String toPattern();

  /**
   * Synthesizes a localized pattern string that represents the current state of this Format object.
   * @return a localized pattern string
   */
  public String toLocalizedPattern();

  /**
   * Apply the given pattern to this Format object.
   * @param pattern a new pattern
   * @throws NullPointerException if `pattern` is null
   * @throws IllegalArgumentException if the given pattern is invalid.
   */
  public void applyPattern(String pattern);

  /**
   * Apply the given pattern to this Format object.
   * @param pattern a new pattern
   * @throws NullPointerException if `pattern` is null
   * @throws IllegalArgumentException if the given pattern is invalid.
   */
  public void applyLocalizedPattern(String pattern);

  /**
   * {@inheritDoc NumberFormat}
   * @param newValue the maximum number of integer digits to be shown.
   */
  public void setMaximumIntegerDigits(int newValue);

  /**
   * {@inheritDoc NumberFormat}
   * @param newValue the minimum number of integer digits to be shown.
   */
  public void setMinimumIntegerDigits(int newValue);

  /**
   * {@inheritDoc NumberFormat}
   * @param newValue the maximum number of fraction digits to be shown.
   */
  public void setMaximumFractionDigits(int newValue);

  /**
   * {@inheritDoc NumberFormat}
   * @param newValue the minimum number of fraction digits to be shown.
   */
  public void setMinimumFractionDigits(int newValue);

  /**
   * {@inheritDoc NumberFormat}
   */
  public int getMaximumIntegerDigits();

  /**
   * {@inheritDoc NumberFormat}
   */
  public int getMinimumIntegerDigits();

  /**
   * {@inheritDoc NumberFormat}
   */
  public int getMaximumFractionDigits();

  /**
   * {@inheritDoc NumberFormat}
   */
  public int getMinimumFractionDigits();

  /**
   * Gets the currency used by this decimal format when formatting currency values.
   * @return the currency used by this decimal format, or `null`
   */
  public Currency getCurrency();

  /**
   * Sets the currency used by this number format when formatting currency values.
   * @param currency the new currency to be used by this decimal format
   * @throws NullPointerException if `currency` is null
   */
  public void setCurrency(Currency currency);

  /**
   * Gets the `java.math.RoundingMode` used in this DecimalFormat.
   * @return The `RoundingMode` used for this DecimalFormat.
   */
  public RoundingMode getRoundingMode();

  /**
   * Sets the `java.math.RoundingMode` used in this DecimalFormat.
   * @param roundingMode The `RoundingMode` to be used
   * @throws NullPointerException if `roundingMode` is null.
   */
  public void setRoundingMode(RoundingMode roundingMode);
}
