import java.lang.classfile.instruction.CharacterRange;

/**
 * A pseudo-instruction which models a single entry in the `CharacterRangeTable` attribute.
 */
public interface CharacterRange extends PseudoInstruction {

  /**
   * The bit mask of STATEMENT `CharacterRangeInfo` kind.
   */
  public static final int FLAG_STATEMENT;

  /**
   * The bit mask of BLOCK `CharacterRangeInfo` kind.
   */
  public static final int FLAG_BLOCK;

  /**
   * The bit mask of ASSIGNMENT `CharacterRangeInfo` kind.
   */
  public static final int FLAG_ASSIGNMENT;

  /**
   * The bit mask of FLOW_CONTROLLER `CharacterRangeInfo` kind.
   */
  public static final int FLAG_FLOW_CONTROLLER;

  /**
   * The bit mask of FLOW_TARGET `CharacterRangeInfo` kind.
   */
  public static final int FLAG_FLOW_TARGET;

  /**
   * The bit mask of INVOKE `CharacterRangeInfo` kind.
   */
  public static final int FLAG_INVOKE;

  /**
   * The bit mask of CREATE `CharacterRangeInfo` kind.
   */
  public static final int FLAG_CREATE;

  /**
   * The bit mask of BRANCH_TRUE `CharacterRangeInfo` kind.
   */
  public static final int FLAG_BRANCH_TRUE;

  /**
   * The bit mask of BRANCH_FALSE `CharacterRangeInfo` kind.
   */
  public static final int FLAG_BRANCH_FALSE;

  /**
   * Returns the start of the instruction range.
   */
  public Label startScope();

  /**
   * Returns the end of the instruction range.
   */
  public Label endScope();

  /**
   * Returns the encoded start of the character range region (inclusive).
   */
  public int characterRangeStart();

  /**
   * Returns the encoded end of the character range region (exclusive).
   */
  public int characterRangeEnd();

  /**
   * A flags word, indicating the kind of range.
   * @return the flags
   */
  public int flags();

  /**
   * Returns a character range pseudo-instruction.
   * @param startScope the start of the instruction range
   * @param endScope the end of the instruction range
   * @param characterRangeStart the encoded start of the character range region (inclusive)
   * @param characterRangeEnd the encoded end of the character range region (exclusive)
   * @param flags a flags word, indicating the kind of range
   * @throws IllegalArgumentException if `flags` is not `u2`
   */
  public static CharacterRange of(Label startScope, Label endScope, int characterRangeStart, int characterRangeEnd, int flags);
}
