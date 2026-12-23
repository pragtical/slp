import java.text.StringCharacterIterator;

/**
 * `StringCharacterIterator` implements the `CharacterIterator` protocol for a `String`.
 */
public class StringCharacterIterator extends CharacterIterator {

  /**
   * Constructs an iterator with an initial index of 0.
   * @param text the `String` to be iterated over
   */
  public StringCharacterIterator(String text);

  /**
   * Constructs an iterator with the specified initial index.
   * @param text The String to be iterated over
   * @param pos Initial iterator position
   * @throws IllegalArgumentException if `pos` is not within the bounds of range (inclusive) from `0` to the length of `text`
   */
  public StringCharacterIterator(String text, int pos);

  /**
   * Constructs an iterator over the given range of the given string, with the index set at the specified position.
   * @param text The String to be iterated over
   * @param begin Index of the first character
   * @param end Index of the character following the last character
   * @param pos Initial iterator position
   * @throws IllegalArgumentException if `begin` and `end` are not within the bounds of range (inclusive) from `0` to the length of `text`, `begin` is greater than `end`, or `pos` is not within the bounds of range (inclusive) from `begin` to `end`
   */
  public StringCharacterIterator(String text, int begin, int end, int pos);

  /**
   * Reset this iterator to point to a new string.
   * @param text The String to be iterated over
   * @throws NullPointerException if `text` is `null`
   */
  public void setText(String text);

  /**
   * Implements CharacterIterator.first() for String.
   */
  public char first();

  /**
   * Implements CharacterIterator.last() for String.
   */
  public char last();

  /**
   * Implements CharacterIterator.setIndex() for String.
   * @throws IllegalArgumentException if `p` is not within the bounds (inclusive) of `#getBeginIndex()` to `#getEndIndex()`
   */
  public char setIndex(int p);

  /**
   * Implements CharacterIterator.current() for String.
   */
  public char current();

  /**
   * Implements CharacterIterator.next() for String.
   */
  public char next();

  /**
   * Implements CharacterIterator.previous() for String.
   */
  public char previous();

  /**
   * Implements CharacterIterator.getBeginIndex() for String.
   */
  public int getBeginIndex();

  /**
   * Implements CharacterIterator.getEndIndex() for String.
   */
  public int getEndIndex();

  /**
   * Implements CharacterIterator.getIndex() for String.
   */
  public int getIndex();

  /**
   * Compares the equality of two StringCharacterIterator objects.
   * @param obj the StringCharacterIterator object to be compared with.
   * @return true if the given obj is the same as this StringCharacterIterator object; false otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Computes a hashcode for this iterator.
   * @return A hash code
   */
  public int hashCode();

  /**
   * Creates a copy of this iterator.
   * @return A copy of this
   */
  public Object clone();
}
