import java.text.SimpleDateFormat;

/**
 * `SimpleDateFormat` is a concrete class for formatting and parsing dates in a locale-sensitive manner.
 */
public class SimpleDateFormat extends DateFormat {

  /**
   * Constructs a `SimpleDateFormat` using the default pattern and date format symbols for the default `FORMAT` locale.
   */
  public SimpleDateFormat();

  /**
   * Constructs a `SimpleDateFormat` using the given pattern and the default date format symbols for the default `FORMAT` locale.
   * @param pattern the pattern describing the date and time format
   * @throws NullPointerException if the given pattern is null
   * @throws IllegalArgumentException if the given pattern is invalid
   */
  public SimpleDateFormat(String pattern);

  /**
   * Constructs a `SimpleDateFormat` using the given pattern and the default date format symbols for the given locale.
   * @param pattern the pattern describing the date and time format
   * @param locale the locale whose date format symbols should be used
   * @throws NullPointerException if the given pattern or locale is null
   * @throws IllegalArgumentException if the given pattern is invalid
   */
  public SimpleDateFormat(String pattern, Locale locale);

  /**
   * Constructs a `SimpleDateFormat` using the given pattern and date format symbols.
   * @param pattern the pattern describing the date and time format
   * @param formatSymbols the date format symbols to be used for formatting
   * @throws NullPointerException if the given pattern or formatSymbols is null
   * @throws IllegalArgumentException if the given pattern is invalid
   */
  public SimpleDateFormat(String pattern, DateFormatSymbols formatSymbols);

  /**
   * Sets the 100-year period 2-digit years will be interpreted as being in to begin on the date the user specifies.
   * @param startDate During parsing, two digit years will be placed in the range `startDate` to `startDate + 100 years`.
   * @throws NullPointerException if `startDate` is `null`.
   */
  public void set2DigitYearStart(Date startDate);

  /**
   * Returns the beginning date of the 100-year period 2-digit years are interpreted as being within.
   * @return the start of the 100-year period into which two digit years are parsed
   */
  public Date get2DigitYearStart();

  /**
   * Formats the given `Date` into a date/time string and appends the result to the given `StringBuffer`.
   * @param date the date-time value to be formatted into a date-time string.
   * @param toAppendTo where the new date-time text is to be appended.
   * @return the formatted date-time string.
   * @throws NullPointerException if any of the parameters is `null`.
   */
  public StringBuffer format(Date date, StringBuffer toAppendTo, FieldPosition pos);

  /**
   * Formats an Object producing an `AttributedCharacterIterator`.
   * @throws NullPointerException if obj is null.
   * @throws IllegalArgumentException if the Format cannot format the given object, or if the Format's pattern string is invalid.
   * @param obj The object to format
   * @return AttributedCharacterIterator describing the formatted value.
   */
  public AttributedCharacterIterator formatToCharacterIterator(Object obj);

  /**
   * Parses text from a string to produce a `Date`.
   * @param text A `String`, part of which should be parsed.
   * @param pos A `ParsePosition` object with index and error index information as described above.
   * @return A `Date` parsed from the string. In case of error, returns null.
   * @throws NullPointerException if `text` or `pos` is null.
   */
  public Date parse(String text, ParsePosition pos);

  /**
   * Returns a pattern string describing this date format.
   * @return a pattern string describing this date format.
   */
  public String toPattern();

  /**
   * Returns a localized pattern string describing this date format.
   * @return a localized pattern string describing this date format.
   */
  public String toLocalizedPattern();

  /**
   * Applies the given pattern string to this date format.
   * @param pattern the new date and time pattern for this date format
   * @throws NullPointerException if the given pattern is null
   * @throws IllegalArgumentException if the given pattern is invalid
   */
  public void applyPattern(String pattern);

  /**
   * Applies the given localized pattern string to this date format.
   * @param pattern a String to be mapped to the new date and time format pattern for this format
   * @throws NullPointerException if the given pattern is null
   * @throws IllegalArgumentException if the given pattern is invalid
   */
  public void applyLocalizedPattern(String pattern);

  /**
   * Gets a copy of the date and time format symbols of this date format.
   * @return the date and time format symbols of this date format
   */
  public DateFormatSymbols getDateFormatSymbols();

  /**
   * Sets the date and time format symbols of this date format.
   * @param newFormatSymbols the new date and time format symbols
   * @throws NullPointerException if the given newFormatSymbols is null
   */
  public void setDateFormatSymbols(DateFormatSymbols newFormatSymbols);

  /**
   * Creates a copy of this `SimpleDateFormat`.
   * @return a clone of this `SimpleDateFormat`
   */
  public Object clone();

  /**
   * Returns the hash code value for this `SimpleDateFormat`.
   */
  public int hashCode();

  /**
   * Returns a string identifying this `SimpleDateFormat`, for debugging.
   */
  public String toString();

  /**
   * Compares the specified object with this `SimpleDateFormat` for equality.
   * @param obj object to be compared for equality
   * @return `true` if the specified object is equal to this `SimpleDateFormat`
   */
  public boolean equals(Object obj);
}
