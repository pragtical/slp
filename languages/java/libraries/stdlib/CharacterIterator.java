import java.text.CharacterIterator;

/**
 * This interface defines a protocol for bidirectional iteration over text.
 */
public interface CharacterIterator extends Cloneable {

  /**
   * Constant that is returned when the iterator has reached either the end or the beginning of the text.
   */
  public static final char DONE;

  /**
   * Sets the position to getBeginIndex() and returns the character at that position.
   * @return the first character in the text, or DONE if the text is empty
   */
  public char first();

  /**
   * Sets the position to getEndIndex()-1 (getEndIndex() if the text is empty) and returns the character at that position.
   * @return the last character in the text, or DONE if the text is empty
   */
  public char last();

  /**
   * Gets the character at the current position (as returned by getIndex()).
   * @return the character at the current position or DONE if the current position is off the end of the text.
   */
  public char current();

  /**
   * Increments the iterator's index by one and returns the character at the new index.
   * @return the character at the new position or DONE if the new position is off the end of the text range.
   */
  public char next();

  /**
   * Decrements the iterator's index by one and returns the character at the new index.
   * @return the character at the new position or DONE if the current position is equal to getBeginIndex().
   */
  public char previous();

  /**
   * Sets the position to the specified position in the text and returns that character.
   * @param position the position within the text. Valid values range from getBeginIndex() to getEndIndex(). An IllegalArgumentException is thrown if an invalid value is supplied.
   * @return the character at the specified position or DONE if the specified position is equal to getEndIndex()
   */
  public char setIndex(int position);

  /**
   * Returns the start index of the text.
   * @return the index at which the text begins.
   */
  public int getBeginIndex();

  /**
   * Returns the end index of the text.
   * @return the index after the last character in the text
   */
  public int getEndIndex();

  /**
   * Returns the current index.
   * @return the current index.
   */
  public int getIndex();

  /**
   * Create a copy of this iterator
   * @return A copy of this
   */
  public Object clone();
}
