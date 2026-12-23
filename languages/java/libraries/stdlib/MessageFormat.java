import java.text.MessageFormat;

/**
 * `MessageFormat` provides a means to produce concatenated messages in a language-neutral way.
 */
public class MessageFormat extends Format {

  /**
   * Constructs a MessageFormat for the default `FORMAT` locale and the specified pattern.
   * @param pattern the pattern for this message format
   * @throws IllegalArgumentException if the pattern is invalid
   * @throws NullPointerException if `pattern` is `null`
   */
  public MessageFormat(String pattern);

  /**
   * Constructs a MessageFormat for the specified locale and pattern.
   * @param pattern the pattern for this message format
   * @param locale the locale for this message format
   * @throws IllegalArgumentException if the pattern is invalid
   * @throws NullPointerException if `pattern` is `null` or `locale` is `null` and the implementation uses a locale-dependent subformat.
   */
  public MessageFormat(String pattern, Locale locale);

  /**
   * Sets the locale to be used when creating or comparing subformats.
   * @param locale the locale to be used when creating or comparing subformats
   */
  public void setLocale(Locale locale);

  /**
   * Gets the locale that's used when creating or comparing subformats.
   * @return the locale used when creating or comparing subformats
   */
  public Locale getLocale();

  /**
   * Sets the pattern used by this message format.
   * @param pattern the pattern for this message format
   * @throws IllegalArgumentException if the pattern is invalid
   * @throws NullPointerException if `pattern` is `null`
   */
  public void applyPattern(String pattern);

  /**
   * {@return a String pattern adhering to the `patterns section` that represents the current state of this `MessageFormat`}
   */
  public String toPattern();

  /**
   * Sets the formats to use for the values passed into `format` methods or returned from `parse` methods.
   * @param newFormats the new formats to use
   * @throws NullPointerException if `newFormats` is null
   */
  public void setFormatsByArgumentIndex(Format[] newFormats);

  /**
   * Sets the formats to use for the format elements in the previously set pattern string.
   * @param newFormats the new formats to use
   * @throws NullPointerException if `newFormats` is null
   */
  public void setFormats(Format[] newFormats);

  /**
   * Sets the format to use for the format elements within the previously set pattern string that use the given argument index.
   * @param argumentIndex the argument index for which to use the new format
   * @param newFormat the new format to use
   */
  public void setFormatByArgumentIndex(int argumentIndex, Format newFormat);

  /**
   * Sets the format to use for the format element with the given format element index within the previously set pattern string.
   * @param formatElementIndex the index of a format element within the pattern
   * @param newFormat the format to use for the specified format element
   * @throws ArrayIndexOutOfBoundsException if `formatElementIndex` is equal to or larger than the number of format elements in the pattern string
   */
  public void setFormat(int formatElementIndex, Format newFormat);

  /**
   * Gets the formats used for the values passed into `format` methods or returned from `parse` methods.
   * @return the formats used for the arguments within the pattern
   */
  public Format[] getFormatsByArgumentIndex();

  /**
   * Gets the formats used for the format elements in the previously set pattern string.
   * @return the formats used for the format elements in the pattern
   */
  public Format[] getFormats();

  /**
   * Formats an array of objects and appends the `MessageFormat`'s pattern, with format elements replaced by the formatted objects, to the provided `StringBuffer`.
   * @param arguments an array of objects to be formatted and substituted.
   * @param result where text is appended.
   * @param pos keeps track on the position of the first replaced argument in the output string.
   * @return the string buffer passed in as `result`, with formatted text appended
   * @throws IllegalArgumentException if an argument in the `arguments` array is not of the type expected by the format element(s) that use it.
   * @throws NullPointerException if `result` is `null` or if the `MessageFormat` instance that calls this method has locale set to null, and the implementation uses a locale-dependent subformat.
   */
  public StringBuffer format(Object[] arguments, StringBuffer result, FieldPosition pos);

  /**
   * Creates a MessageFormat with the given pattern and uses it to format the given arguments.
   * @param pattern the pattern string
   * @param arguments object(s) to format
   * @return the formatted string
   * @throws IllegalArgumentException if the pattern is invalid, or if an argument in the `arguments` array is not of the type expected by the format element(s) that use it.
   * @throws NullPointerException if `pattern` is `null`
   */
  public static String format(String pattern, Object... arguments);

  /**
   * Formats an array of objects and appends the `MessageFormat`'s pattern, with format elements replaced by the formatted objects, to the provided `StringBuffer`.
   * @param arguments an array of objects to be formatted and substituted.
   * @param result where text is appended.
   * @param pos keeps track on the position of the first replaced argument in the output string.
   * @throws IllegalArgumentException if an argument in the `arguments` array is not of the type expected by the format element(s) that use it.
   * @throws NullPointerException if `result` is `null` or if the `MessageFormat` instance that calls this method has locale set to null, and the implementation uses a locale-dependent subformat.
   */
  public StringBuffer format(Object arguments, StringBuffer result, FieldPosition pos);

  /**
   * Formats an array of objects and inserts them into the `MessageFormat`'s pattern, producing an `AttributedCharacterIterator`.
   * @param arguments an array of objects to be formatted and substituted.
   * @return AttributedCharacterIterator describing the formatted value.
   * @throws NullPointerException if `arguments` is null.
   * @throws IllegalArgumentException if an argument in the `arguments` array is not of the type expected by the format element(s) that use it.
   */
  public AttributedCharacterIterator formatToCharacterIterator(Object arguments);

  /**
   * Parses the string.
   * @param source the string to parse
   * @param pos the parse position
   * @return an array of parsed objects
   * @throws NullPointerException if `pos` is `null` for a non-null `source` string.
   */
  public Object[] parse(String source, ParsePosition pos);

  /**
   * Parses text from the beginning of the given string to produce an object array.
   * @param source A `String` whose beginning should be parsed.
   * @return An `Object` array parsed from the string.
   * @throws ParseException if the beginning of the specified string cannot be parsed.
   */
  public Object[] parse(String source);

  /**
   * Parses text from a string to produce an object array.
   * @param source A `String`, part of which should be parsed.
   * @param pos A `ParsePosition` object with index and error index information as described above.
   * @return An `Object` array parsed from the string. In case of error, returns null.
   * @throws NullPointerException if `pos` is null.
   */
  public Object parseObject(String source, ParsePosition pos);

  /**
   * Creates and returns a copy of this object.
   * @return a clone of this instance.
   */
  public Object clone();

  /**
   * Compares the specified object with this `MessageFormat` for equality.
   * @param obj object to be compared for equality
   * @return `true` if the specified object is equal to this `MessageFormat`
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this `MessageFormat`.
   */
  public int hashCode();

  /**
   * Returns a string identifying this `MessageFormat`, for debugging.
   */
  public String toString();
}
