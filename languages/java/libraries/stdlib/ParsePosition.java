import java.text.ParsePosition;

/**
 * `ParsePosition` is a simple class used by `Format` and its subclasses to keep track of the current position during parsing.
 */
public class ParsePosition {

  /**
   * Retrieve the current parse position.
   * @return the current parse position
   */
  public int getIndex();

  /**
   * Set the current parse position.
   * @param index the current parse position
   */
  public void setIndex(int index);

  /**
   * Create a new ParsePosition with the given initial index.
   * @param index initial index
   */
  public ParsePosition(int index);

  /**
   * Set the index at which a parse error occurred.
   * @param ei the index at which an error occurred
   */
  public void setErrorIndex(int ei);

  /**
   * Retrieve the index at which an error occurred, or -1 if the error index has not been set.
   * @return the index at which an error occurred
   */
  public int getErrorIndex();

  /**
   * Overrides equals
   */
  public boolean equals(Object obj);

  /**
   * Returns a hash code for this ParsePosition.
   */
  public int hashCode();

  /**
   * Return a string representation of this ParsePosition.
   * @return a string representation of this object
   */
  public String toString();
}
