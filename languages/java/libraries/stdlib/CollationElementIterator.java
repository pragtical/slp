import java.text.CollationElementIterator;

/**
 * The `CollationElementIterator` class is used as an iterator to walk through each character of an international string.
 */
public class CollationElementIterator {

  /**
   * Null order which indicates the end of string is reached by the cursor.
   */
  public static final int NULLORDER;

  /**
   * Resets the cursor to the beginning of the string.
   */
  public void reset();

  /**
   * Get the next collation element in the string.
   * @return the next collation element
   */
  public int next();

  /**
   * Get the previous collation element in the string.
   * @return the previous collation element
   */
  public int previous();

  /**
   * Return the primary component of a collation element.
   * @param order the collation element
   * @return the element's primary component
   */
  public static int primaryOrder(int order);

  /**
   * Return the secondary component of a collation element.
   * @param order the collation element
   * @return the element's secondary component
   */
  public static short secondaryOrder(int order);

  /**
   * Return the tertiary component of a collation element.
   * @param order the collation element
   * @return the element's tertiary component
   */
  public static short tertiaryOrder(int order);

  /**
   * Sets the iterator to point to the collation element corresponding to the specified character (the parameter is a CHARACTER offset in the original string, not an offset into its corresponding sequence of collation elements).
   * @param newOffset The new character offset into the original text.
   */
  public void setOffset(int newOffset);

  /**
   * Returns the character offset in the original text corresponding to the next collation element.
   * @return The character offset in the original text corresponding to the collation element that will be returned by the next call to next().
   */
  public int getOffset();

  /**
   * Return the maximum length of any expansion sequences that end with the specified comparison order.
   * @param order a collation order returned by previous or next.
   * @return the maximum length of any expansion sequences ending with the specified order.
   */
  public int getMaxExpansion(int order);

  /**
   * Set a new string over which to iterate.
   * @param source the new source text
   */
  public void setText(String source);

  /**
   * Set a new string over which to iterate.
   * @param source the new source text.
   */
  public void setText(CharacterIterator source);
}
