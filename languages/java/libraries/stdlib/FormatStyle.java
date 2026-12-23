import java.time.format.FormatStyle;

/**
 * Enumeration of the style of a localized date, time or date-time formatter.
 */
public class FormatStyle {

  /**
   * Return the FormatStyle constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static FormatStyle[] values();

  /**
   * Look up a FormatStyle constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static FormatStyle valueOf(String name);

  /**
   * Full text style, with the most detail.
   */
  public static final FormatStyle FULL;

  /**
   * Long text style, with lots of detail.
   */
  public static final FormatStyle LONG;

  /**
   * Medium text style, with some detail.
   */
  public static final FormatStyle MEDIUM;

  /**
   * Short text style, typically numeric.
   */
  public static final FormatStyle SHORT;
}
