import java.text.Bidi;

/**
 * This class implements the Unicode Bidirectional Algorithm.
 */
public class Bidi {

  /**
   * Constant indicating base direction is left-to-right.
   */
  public static final int DIRECTION_LEFT_TO_RIGHT;

  /**
   * Constant indicating base direction is right-to-left.
   */
  public static final int DIRECTION_RIGHT_TO_LEFT;

  /**
   * Constant indicating that the base direction depends on the first strong directional character in the text according to the Unicode Bidirectional Algorithm.
   */
  public static final int DIRECTION_DEFAULT_LEFT_TO_RIGHT;

  /**
   * Constant indicating that the base direction depends on the first strong directional character in the text according to the Unicode Bidirectional Algorithm.
   */
  public static final int DIRECTION_DEFAULT_RIGHT_TO_LEFT;

  /**
   * Create Bidi from the given paragraph of text and base direction.
   * @param paragraph a paragraph of text
   * @param flags a collection of flags that control the algorithm. The algorithm understands the flags DIRECTION_LEFT_TO_RIGHT, DIRECTION_RIGHT_TO_LEFT, DIRECTION_DEFAULT_LEFT_TO_RIGHT, and DIRECTION_DEFAULT_RIGHT_TO_LEFT. Other values are reserved.
   */
  public Bidi(String paragraph, int flags);

  /**
   * Create Bidi from the given paragraph of text.
   * @param paragraph a paragraph of text with optional character and paragraph attribute information
   */
  public Bidi(AttributedCharacterIterator paragraph);

  /**
   * Create Bidi from the given text, embedding, and direction information.
   * @param text an array containing the paragraph of text to process.
   * @param textStart the index into the text array of the start of the paragraph.
   * @param embeddings an array containing embedding values for each character in the paragraph. This can be null, in which case it is assumed that there is no external embedding information.
   * @param embStart the index into the embedding array of the start of the paragraph.
   * @param paragraphLength the length of the paragraph in the text and embeddings arrays.
   * @param flags a collection of flags that control the algorithm. The algorithm understands the flags DIRECTION_LEFT_TO_RIGHT, DIRECTION_RIGHT_TO_LEFT, DIRECTION_DEFAULT_LEFT_TO_RIGHT, and DIRECTION_DEFAULT_RIGHT_TO_LEFT. Other values are reserved.
   */
  public Bidi(char[] text, int textStart, byte[] embeddings, int embStart, int paragraphLength, int flags);

  /**
   * Create a Bidi object representing the bidi information on a line of text within the paragraph represented by the current Bidi.
   * @param lineStart the offset from the start of the paragraph to the start of the line.
   * @param lineLimit the offset from the start of the paragraph to the limit of the line.
   * @return a `Bidi` object
   */
  public Bidi createLineBidi(int lineStart, int lineLimit);

  /**
   * Return true if the line is not left-to-right or right-to-left.
   * @return true if the line is not left-to-right or right-to-left.
   */
  public boolean isMixed();

  /**
   * Return true if the line is all left-to-right text and the base direction is left-to-right.
   * @return true if the line is all left-to-right text and the base direction is left-to-right
   */
  public boolean isLeftToRight();

  /**
   * Return true if the line is all right-to-left text, and the base direction is right-to-left.
   * @return true if the line is all right-to-left text, and the base direction is right-to-left
   */
  public boolean isRightToLeft();

  /**
   * Return the length of text in the line.
   * @return the length of text in the line
   */
  public int getLength();

  /**
   * Return true if the base direction is left-to-right.
   * @return true if the base direction is left-to-right
   */
  public boolean baseIsLeftToRight();

  /**
   * Return the base level (0 if left-to-right, 1 if right-to-left).
   * @return the base level
   */
  public int getBaseLevel();

  /**
   * Return the resolved level of the character at offset.
   * @param offset the index of the character for which to return the level
   * @return the resolved level of the character at offset
   */
  public int getLevelAt(int offset);

  /**
   * Return the number of level runs.
   * @return the number of level runs
   */
  public int getRunCount();

  /**
   * Return the level of the nth logical run in this line.
   * @param run the index of the run, between 0 and `getRunCount()`
   * @return the level of the run
   */
  public int getRunLevel(int run);

  /**
   * Return the index of the character at the start of the nth logical run in this line, as an offset from the start of the line.
   * @param run the index of the run, between 0 and `getRunCount()`
   * @return the start of the run
   */
  public int getRunStart(int run);

  /**
   * Return the index of the character past the end of the nth logical run in this line, as an offset from the start of the line.
   * @param run the index of the run, between 0 and `getRunCount()`
   * @return limit the limit of the run
   */
  public int getRunLimit(int run);

  /**
   * Return true if the specified text requires bidi analysis.
   * @param text the text containing the characters to test
   * @param start the start of the range of characters to test
   * @param limit the limit of the range of characters to test
   * @return true if the range of characters requires bidi analysis
   */
  public static boolean requiresBidi(char[] text, int start, int limit);

  /**
   * Reorder the objects in the array into visual order based on their levels.
   * @param levels an array representing the bidi level of each object
   * @param levelStart the start position in the levels array
   * @param objects the array of objects to be reordered into visual order
   * @param objectStart the start position in the objects array
   * @param count the number of objects to reorder
   */
  public static void reorderVisually(byte[] levels, int levelStart, Object[] objects, int objectStart, int count);

  /**
   * Display the bidi internal state, used in debugging.
   */
  public String toString();
}
