import java.time.format.SignStyle;

/**
 * Enumeration of ways to handle the positive/negative sign.
 */
public class SignStyle {

  /**
   * Return the SignStyle constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static SignStyle[] values();

  /**
   * Look up a SignStyle constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static SignStyle valueOf(String name);

  /**
   * Style to output the sign only if the value is negative.
   */
  public static final SignStyle NORMAL;

  /**
   * Style to always output the sign, where zero will output '+'.
   */
  public static final SignStyle ALWAYS;

  /**
   * Style to never output sign, only outputting the absolute value.
   */
  public static final SignStyle NEVER;

  /**
   * Style to block negative values, throwing an exception on printing.
   */
  public static final SignStyle NOT_NEGATIVE;

  /**
   * Style to always output the sign if the value exceeds the pad width.
   */
  public static final SignStyle EXCEEDS_PAD;
}
