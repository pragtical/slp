import java.time.format.TextStyle;

/**
 * Enumeration of the style of text formatting and parsing.
 */
public class TextStyle {

  /**
   * Return the TextStyle constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static TextStyle[] values();

  /**
   * Look up a TextStyle constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static TextStyle valueOf(String name);

  /**
   * Full text, typically the full description.
   */
  public static final TextStyle FULL;

  /**
   * Full text for stand-alone use, typically the full description.
   */
  public static final TextStyle FULL_STANDALONE;

  /**
   * Short text, typically an abbreviation.
   */
  public static final TextStyle SHORT;

  /**
   * Short text for stand-alone use, typically an abbreviation.
   */
  public static final TextStyle SHORT_STANDALONE;

  /**
   * Narrow text, typically a single letter.
   */
  public static final TextStyle NARROW;

  /**
   * Narrow text for stand-alone use, typically a single letter.
   */
  public static final TextStyle NARROW_STANDALONE;

  /**
   * Returns true if the Style is a stand-alone style.
   * @return true if the style is a stand-alone style.
   */
  public boolean isStandalone();

  /**
   * Returns the stand-alone style with the same size.
   */
  public TextStyle asStandalone();

  /**
   * Returns the normal style with the same size.
   * @return the normal style with the same size
   */
  public TextStyle asNormal();
}
