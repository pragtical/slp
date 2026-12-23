import java.util.StringJoiner;

/**
 * `StringJoiner` is used to construct a sequence of characters separated by a delimiter and optionally starting with a supplied prefix and ending with a supplied suffix.
 */
public class StringJoiner {

  /**
   * Constructs a `StringJoiner` with no characters in it, with no `prefix` or `suffix`, and a copy of the supplied `delimiter`.
   * @param delimiter the sequence of characters to be used between each element added to the `StringJoiner` value
   * @throws NullPointerException if `delimiter` is `null`
   */
  public StringJoiner(CharSequence delimiter);

  /**
   * Constructs a `StringJoiner` with no characters in it using copies of the supplied `prefix`, `delimiter` and `suffix`.
   * @param delimiter the sequence of characters to be used between each element added to the `StringJoiner`
   * @param prefix the sequence of characters to be used at the beginning
   * @param suffix the sequence of characters to be used at the end
   * @throws NullPointerException if `prefix`, `delimiter`, or `suffix` is `null`
   */
  public StringJoiner(CharSequence delimiter, CharSequence prefix, CharSequence suffix);

  /**
   * Sets the sequence of characters to be used when determining the string representation of this `StringJoiner` and no elements have been added yet, that is, when it is empty.
   * @param emptyValue the characters to return as the value of an empty `StringJoiner`
   * @return this `StringJoiner` itself so the calls may be chained
   * @throws NullPointerException when the `emptyValue` parameter is `null`
   */
  public StringJoiner setEmptyValue(CharSequence emptyValue);

  /**
   * Returns the current value, consisting of the `prefix`, the values added so far separated by the `delimiter`, and the `suffix`, unless no elements have been added in which case, the `prefix + suffix` or the `emptyValue` characters are returned.
   * @return the string representation of this `StringJoiner`
   */
  public String toString();

  /**
   * Adds a copy of the given `CharSequence` value as the next element of the `StringJoiner` value.
   * @param newElement The element to add
   * @return a reference to this `StringJoiner`
   */
  public StringJoiner add(CharSequence newElement);

  /**
   * Adds the contents of the given `StringJoiner` without prefix and suffix as the next element if it is non-empty.
   * @param other The `StringJoiner` whose contents should be merged into this one
   * @throws NullPointerException if the other `StringJoiner` is null
   * @return This `StringJoiner`
   */
  public StringJoiner merge(StringJoiner other);

  /**
   * Returns the length of the `String` representation of this `StringJoiner`.
   * @return the length of the current value of `StringJoiner`
   */
  public int length();
}
