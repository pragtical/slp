import java.text.Format;

/**
 * `Format` is an abstract base class for formatting locale-sensitive information such as dates, messages, numbers, and lists.
 */
public class Format extends Serializable, Cloneable {

  /**
   * Formats an object to produce a string.
   * @param obj The object to format
   * @return Formatted string.
   * @throws IllegalArgumentException if the Format cannot format the given object
   */
  public String format(Object obj);

  /**
   * Formats an object and appends the resulting text to a given string buffer.
   * @param obj The object to format
   * @param toAppendTo where the text is to be appended
   * @param pos A `FieldPosition` identifying a field in the formatted text
   * @return the string buffer passed in as `toAppendTo`, with formatted text appended
   * @throws NullPointerException if `toAppendTo` or `pos` is null
   * @throws IllegalArgumentException if the Format cannot format the given object
   */
  public StringBuffer format(Object obj, StringBuffer toAppendTo, FieldPosition pos);

  /**
   * Formats an Object producing an `AttributedCharacterIterator`.
   * @throws NullPointerException if obj is null.
   * @throws IllegalArgumentException when the Format cannot format the given object.
   * @param obj The object to format
   * @return AttributedCharacterIterator describing the formatted value.
   */
  public AttributedCharacterIterator formatToCharacterIterator(Object obj);

  /**
   * Parses text from the given string to produce an object.
   * @param source the `String` to parse
   * @param pos A `ParsePosition` object with index and error index information as described above.
   * @return An `Object` parsed from the string. In case of error, returns `null`.
   * @throws NullPointerException if `source` or `pos` is `null`.
   */
  public Object parseObject(String source, ParsePosition pos);

  /**
   * Parses text from the beginning of the given string to produce an object.
   * @param source A `String`, to be parsed from the beginning.
   * @return An `Object` parsed from the string.
   * @throws ParseException if parsing fails
   * @throws NullPointerException if `source` is `null`.
   */
  public Object parseObject(String source);

  /**
   * Creates and returns a copy of this object.
   * @return a clone of this instance.
   */
  public Object clone();
}
