import java.text.AttributedString;

/**
 * An AttributedString holds text and related attribute information.
 */
public class AttributedString {

  /**
   * Constructs an AttributedString instance with the given text.
   * @param text The text for this attributed string.
   * @throws NullPointerException if `text` is null.
   */
  public AttributedString(String text);

  /**
   * Constructs an AttributedString instance with the given text and attributes.
   * @param text The text for this attributed string.
   * @param attributes The attributes that apply to the entire string.
   * @throws NullPointerException if `text` or `attributes` is null.
   * @throws IllegalArgumentException if the text has length 0 and the attributes parameter is not an empty Map (attributes cannot be applied to a 0-length range).
   */
  public AttributedString(String text, Map<? extends Attribute, ?> attributes);

  /**
   * Constructs an AttributedString instance with the given attributed text represented by AttributedCharacterIterator.
   * @param text The text for this attributed string.
   * @throws NullPointerException if `text` is null.
   */
  public AttributedString(AttributedCharacterIterator text);

  /**
   * Constructs an AttributedString instance with the subrange of the given attributed text represented by AttributedCharacterIterator.
   * @param text The text for this attributed string.
   * @param beginIndex Index of the first character of the range.
   * @param endIndex Index of the character following the last character of the range.
   * @throws NullPointerException if `text` is null.
   * @throws IllegalArgumentException if the subrange given by beginIndex and endIndex is out of the text range.
   */
  public AttributedString(AttributedCharacterIterator text, int beginIndex, int endIndex);

  /**
   * Constructs an AttributedString instance with the subrange of the given attributed text represented by AttributedCharacterIterator.
   * @param text The text for this attributed string.
   * @param beginIndex Index of the first character of the range.
   * @param endIndex Index of the character following the last character of the range.
   * @param attributes Specifies attributes to be extracted from the text. If null is specified, all available attributes will be used.
   * @throws NullPointerException if `text` is null.
   * @throws IllegalArgumentException if the subrange given by beginIndex and endIndex is out of the text range.
   */
  public AttributedString(AttributedCharacterIterator text, int beginIndex, int endIndex, Attribute[] attributes);

  /**
   * Adds an attribute to the entire string.
   * @param attribute the attribute key
   * @param value the value of the attribute; may be null
   * @throws NullPointerException if `attribute` is null.
   * @throws IllegalArgumentException if the AttributedString has length 0 (attributes cannot be applied to a 0-length range).
   */
  public void addAttribute(Attribute attribute, Object value);

  /**
   * Adds an attribute to a subrange of the string.
   * @param attribute the attribute key
   * @param value The value of the attribute. May be null.
   * @param beginIndex Index of the first character of the range.
   * @param endIndex Index of the character following the last character of the range.
   * @throws NullPointerException if `attribute` is null.
   * @throws IllegalArgumentException if beginIndex is less than 0, endIndex is greater than the length of the string, or beginIndex and endIndex together don't define a non-empty subrange of the string.
   */
  public void addAttribute(Attribute attribute, Object value, int beginIndex, int endIndex);

  /**
   * Adds a set of attributes to a subrange of the string.
   * @param attributes The attributes to be added to the string.
   * @param beginIndex Index of the first character of the range.
   * @param endIndex Index of the character following the last character of the range.
   * @throws NullPointerException if `attributes` is null.
   * @throws IllegalArgumentException if beginIndex is less than 0, endIndex is greater than the length of the string, or beginIndex and endIndex together don't define a non-empty subrange of the string and the attributes parameter is not an empty Map.
   */
  public void addAttributes(Map<? extends Attribute, ?> attributes, int beginIndex, int endIndex);

  /**
   * Creates an AttributedCharacterIterator instance that provides access to the entire contents of this string.
   * @return An iterator providing access to the text and its attributes.
   */
  public AttributedCharacterIterator getIterator();

  /**
   * Creates an AttributedCharacterIterator instance that provides access to selected contents of this string.
   * @param attributes a list of attributes that the client is interested in
   * @return an iterator providing access to the entire text and its selected attributes
   */
  public AttributedCharacterIterator getIterator(Attribute[] attributes);

  /**
   * Creates an AttributedCharacterIterator instance that provides access to selected contents of this string.
   * @param attributes a list of attributes that the client is interested in
   * @param beginIndex the index of the first character
   * @param endIndex the index of the character following the last character
   * @return an iterator providing access to the text and its attributes
   * @throws IllegalArgumentException if beginIndex is less than 0, endIndex is greater than the length of the string, or beginIndex is greater than endIndex.
   */
  public AttributedCharacterIterator getIterator(Attribute[] attributes, int beginIndex, int endIndex);
}
