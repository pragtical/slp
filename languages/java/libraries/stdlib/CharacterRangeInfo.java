import java.lang.classfile.attribute.CharacterRangeInfo;

/**
 * Models a single character range entry in the `CharacterRangeTableAttribute`.
 */
public interface CharacterRangeInfo {

  /**
   * Returns the start of indices in the code array, inclusive.
   */
  public int startPc();

  /**
   * Returns the end of indices in the code array, exclusive.
   */
  public int endPc();

  /**
   * {@return the encoded start of character positions in the source file, inclusive}
   */
  public int characterRangeStart();

  /**
   * {@return the encoded end of character positions in the source file, exclusive}
   */
  public int characterRangeEnd();

  /**
   * Returns the flags of this character range entry.
   */
  public int flags();

  /**
   * Returns a character range entry.
   * @param startPc the start of indices in the code array, inclusive
   * @param endPc the end of indices in the code array, exclusive
   * @param characterRangeStart the encoded start of character positions in the source file, inclusive
   * @param characterRangeEnd the encoded end of character positions in the source file, exclusive
   * @param flags the flags of this entry
   * @throws IllegalArgumentException if `startPc`, `endPc`, or `flags` is not `u2`
   */
  public static CharacterRangeInfo of(int startPc, int endPc, int characterRangeStart, int characterRangeEnd, int flags);
}
