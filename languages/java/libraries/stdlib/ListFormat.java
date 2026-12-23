import java.text.ListFormat;

/**
 * `ListFormat` formats or parses a list of strings in a locale-sensitive way.
 */
public class ListFormat extends Format {

  /**
   * Returns the available locales that support ListFormat.
   */
  public static Locale[] getAvailableLocales();

  /**
   * {@return the ListFormat object for the default `FORMAT Locale`, `STANDARD` type, and `FULL` style}
   */
  public static ListFormat getInstance();

  /**
   * {@return the ListFormat object for the specified `Locale`, `Type`, and `Style`}
   * @param locale `Locale` to be used, not null
   * @param type type of the ListFormat. One of `STANDARD`, `OR`, or `UNIT`, not null
   * @param style style of the ListFormat. One of `FULL`, `SHORT`, or `NARROW`, not null
   * @throws NullPointerException if any of the arguments are null
   */
  public static ListFormat getInstance(Locale locale, Type type, Style style);

  /**
   * Returns the ListFormat object for the specified patterns.
   * @param patterns array of patterns, not null
   * @throws IllegalArgumentException if the length `patterns` array is not 5, or any of `start`, `middle`, `end`, `two`, or `three` patterns cannot be parsed.
   * @throws NullPointerException if `patterns` is null.
   */
  public static ListFormat getInstance(String[] patterns);

  /**
   * Returns the `Locale` of this ListFormat.
   */
  public Locale getLocale();

  /**
   * Returns the patterns used in this ListFormat.
   */
  public String[] getPatterns();

  /**
   * {@return the string that consists of the input strings, concatenated with the patterns of this `ListFormat`}
   * @param input The list of input strings to format. There should at least one String element in this list, otherwise an `IllegalArgumentException` is thrown.
   * @throws IllegalArgumentException if the length of `input` is zero.
   * @throws NullPointerException if `input` is null.
   */
  public String format(List<String> input);

  /**
   * Formats an object and appends the resulting text to a given string buffer.
   * @param obj The object to format. Must be a List or an array of Object.
   * @param toAppendTo where the text is to be appended
   * @param pos Ignored. Not used in ListFormat. May be null
   * @return the string buffer passed in as `toAppendTo`, with formatted text appended
   * @throws NullPointerException if `obj` or `toAppendTo` is null
   * @throws IllegalArgumentException if `obj` is neither a `List` nor an array of `Object`s, or its length is zero.
   */
  public StringBuffer format(Object obj, StringBuffer toAppendTo, FieldPosition pos);

  /**
   * Returns the parsed list of strings from the `source` string.
   * @param source the string to parse, not null.
   * @throws ParseException if parse failed
   * @throws NullPointerException if source is null
   */
  public List<String> parse(String source);

  /**
   * Parses text from a string to produce a list of strings.
   * @param source A string, part of which should be parsed.
   * @param parsePos A `ParsePosition` object with index and error index information as described above.
   * @return A list of string parsed from the `source`. In case of error, returns null.
   * @throws NullPointerException if `source` or `parsePos` is null.
   * @throws IndexOutOfBoundsException if the starting index given by `parsePos` is outside `source`.
   */
  public Object parseObject(String source, ParsePosition parsePos);

  /**
   * Format the list and return an iterator over the resulting text and its field attributes.
   */
  public AttributedCharacterIterator formatToCharacterIterator(Object arguments);

  /**
   * Compares the specified object with this `ListFormat` for equality.
   * @param obj the object to be compared for equality.
   * @return `true` if the specified object is equal to this `ListFormat`
   */
  public boolean equals(Object obj);

  /**
   * Return a hash for this `ListFormat`. Equal instances must have the same hash, but a matching hash alone does not establish equality.
   */
  public int hashCode();

  /**
   * Returns a string identifying this `ListFormat`, for debugging.
   */
  public String toString();
}
