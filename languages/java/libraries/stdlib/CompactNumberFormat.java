import java.text.CompactNumberFormat;

/**
 * `CompactNumberFormat` is a concrete subclass of `NumberFormat` that formats a decimal number in a localized compact form.
 */
public class CompactNumberFormat extends NumberFormat {

  /**
   * Creates a `CompactNumberFormat` using the given decimal pattern, decimal format symbols and compact patterns.
   * @param decimalPattern a `decimal pattern` for general number formatting
   * @param symbols the set of symbols to be used
   * @param compactPatterns an array of `compact number patterns`
   * @throws NullPointerException if any of the given arguments is `null`
   * @throws IllegalArgumentException if the given `decimalPattern` or the `compactPatterns` array contains an invalid pattern or if a `null` appears in the array of compact patterns
   */
  public CompactNumberFormat(String decimalPattern, DecimalFormatSymbols symbols, String[] compactPatterns);

  /**
   * Creates a `CompactNumberFormat` using the given decimal pattern, decimal format symbols, compact patterns, and plural rules.
   * @param decimalPattern a `decimal pattern` for general number formatting
   * @param symbols the set of symbols to be used
   * @param compactPatterns an array of `compact number patterns`
   * @param pluralRules a String designating plural rules which associate the `Count` keyword, such as "`one`", and the actual integer number. Its syntax is defined in Unicode Consortium's Plural rules syntax
   * @throws NullPointerException if any of the given arguments is `null`
   * @throws IllegalArgumentException if the given `decimalPattern`, the `compactPatterns` array contains an invalid pattern, a `null` appears in the array of compact patterns, or if the given `pluralRules` contains an invalid syntax
   */
  public CompactNumberFormat(String decimalPattern, DecimalFormatSymbols symbols, String[] compactPatterns, String pluralRules);

  /**
   * Formats a number to produce a string representing its compact form.
   * @param number the number to format
   * @param toAppendTo the `StringBuffer` to which the formatted text is to be appended
   * @return the `StringBuffer` passed in as `toAppendTo`
   * @throws IllegalArgumentException if `number` is `null` or not an instance of `Number`
   * @throws NullPointerException if `toAppendTo` or `fieldPosition` is `null`
   * @throws ArithmeticException if rounding is needed with rounding mode being set to `RoundingMode.UNNECESSARY`
   */
  public StringBuffer format(Object number, StringBuffer toAppendTo, FieldPosition fieldPosition);

  /**
   * Formats a double to produce a string representing its compact form.
   * @param number the double number to format
   * @param result where the text is to be appended
   * @return the `StringBuffer` passed in as `result`
   * @throws NullPointerException if `result` or `fieldPosition` is `null`
   * @throws ArithmeticException if rounding is needed with rounding mode being set to `RoundingMode.UNNECESSARY`
   */
  public StringBuffer format(double number, StringBuffer result, FieldPosition fieldPosition);

  /**
   * Formats a long to produce a string representing its compact form.
   * @param number the long number to format
   * @param result where the text is to be appended
   * @return the `StringBuffer` passed in as `result`
   * @throws NullPointerException if `result` or `fieldPosition` is `null`
   * @throws ArithmeticException if rounding is needed with rounding mode being set to `RoundingMode.UNNECESSARY`
   */
  public StringBuffer format(long number, StringBuffer result, FieldPosition fieldPosition);

  /**
   * Formats an Object producing an `AttributedCharacterIterator`.
   * @throws NullPointerException if obj is null
   * @throws IllegalArgumentException when the Format cannot format the given object
   * @throws ArithmeticException if rounding is needed with rounding mode being set to `RoundingMode.UNNECESSARY`
   * @param obj The object to format
   * @return an `AttributedCharacterIterator` describing the formatted value
   */
  public AttributedCharacterIterator formatToCharacterIterator(Object obj);

  /**
   * {@inheritDoc NumberFormat}
   * @param text the string to be parsed
   * @param pos a `ParsePosition` object with index and error index information as described above
   * @return the parsed value, or `null` if the parse fails
   * @throws NullPointerException if `text` or `pos` is null
   */
  public Number parse(String text, ParsePosition pos);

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
   * @param newValue the minimum number of fraction digits to be shown.
   */
  public void setMinimumFractionDigits(int newValue);

  /**
   * {@inheritDoc NumberFormat}
   * @param newValue the maximum number of fraction digits to be shown.
   */
  public void setMaximumFractionDigits(int newValue);

  /**
   * Gets the `java.math.RoundingMode` used in this `CompactNumberFormat`.
   * @return the `RoundingMode` used for this `CompactNumberFormat`
   */
  public RoundingMode getRoundingMode();

  /**
   * Sets the `java.math.RoundingMode` used in this `CompactNumberFormat`.
   * @param roundingMode the `RoundingMode` to be used
   * @throws NullPointerException if `roundingMode` is `null`
   */
  public void setRoundingMode(RoundingMode roundingMode);

  /**
   * Returns the grouping size.
   * @return the grouping size
   */
  public int getGroupingSize();

  /**
   * Sets the grouping size.
   * @param newValue the new grouping size
   * @throws IllegalArgumentException if `newValue` is negative or larger than 127
   */
  public void setGroupingSize(int newValue);

  /**
   * Returns true if grouping is used in this format.
   * @return `true` if grouping is used; `false` otherwise
   */
  public boolean isGroupingUsed();

  /**
   * Sets whether or not grouping will be used in this format.
   * @param newValue `true` if grouping is used; `false` otherwise
   */
  public void setGroupingUsed(boolean newValue);

  /**
   * Returns true if this format parses only an integer from the number component of a compact number.
   * @return `true` if compact numbers should be parsed as integers only; `false` otherwise
   */
  public boolean isParseIntegerOnly();

  /**
   * Sets whether or not this format parses only an integer from the number component of a compact number.
   * @param value `true` if compact numbers should be parsed as integers only; `false` otherwise
   */
  public void setParseIntegerOnly(boolean value);

  /**
   * {@inheritDoc NumberFormat}
   */
  public boolean isStrict();

  /**
   * {@inheritDoc NumberFormat}
   */
  public void setStrict(boolean strict);

  /**
   * Returns whether the `#parse(String, ParsePosition)` method returns `BigDecimal`.
   * @return `true` if the parse method returns BigDecimal; `false` otherwise
   */
  public boolean isParseBigDecimal();

  /**
   * Sets whether the `#parse(String, ParsePosition)` method returns `BigDecimal`.
   * @param newValue `true` if the parse method returns BigDecimal; `false` otherwise
   */
  public void setParseBigDecimal(boolean newValue);

  /**
   * Compares the specified object with this `CompactNumberFormat` for equality.
   * @param obj the object to compare with
   * @return true if this is equal to the other `CompactNumberFormat`
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code for this `CompactNumberFormat`.
   */
  public int hashCode();

  /**
   * Returns a string identifying this `CompactNumberFormat`, for debugging.
   */
  public String toString();

  /**
   * Creates and returns a copy of this `CompactNumberFormat` instance.
   * @return a clone of this instance
   */
  public CompactNumberFormat clone();
}
