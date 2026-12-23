import java.lang.classfile.attribute.CharacterRangeTableAttribute;

/**
 * Models the `CharacterRangeTable` attribute, which is a bidirectional mapping from ranges of positions in the source file to ranges of indices into the `code` array.
 */
public interface CharacterRangeTableAttribute extends Attribute {

  /**
   * Returns the entries of the character range table.
   */
  public List<CharacterRangeInfo> characterRangeTable();

  /**
   * Returns a `CharacterRangeTable` attribute.
   * @param ranges the descriptions of the character ranges
   * @throws IllegalArgumentException if the number of ranges exceeds the limit of `u2`
   */
  public static CharacterRangeTableAttribute of(List<CharacterRangeInfo> ranges);
}
