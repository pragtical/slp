import java.text.CollationKey;

/**
 * A `CollationKey` represents a `String` under the rules of a specific `Collator` object.
 */
public class CollationKey extends Comparable {

  /**
   * Compare this CollationKey to the target CollationKey.
   * @param target target CollationKey
   * @return Returns an integer value. Value is less than zero if this is less than target, value is zero if this and target are equal and value is greater than zero if this is greater than target.
   */
  public int compareTo(CollationKey target);

  /**
   * Returns the String that this CollationKey represents.
   * @return the source string of this CollationKey
   */
  public String getSourceString();

  /**
   * Converts the CollationKey to a sequence of bits.
   * @return a byte array representation of the CollationKey
   */
  public byte[] toByteArray();
}
