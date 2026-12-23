import java.time.chrono.MinguoEra;

/**
 * An era in the Minguo calendar system.
 */
public class MinguoEra extends Era {

  /**
   * Return the MinguoEra constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static MinguoEra[] values();

  /**
   * Look up a MinguoEra constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static MinguoEra valueOf(String name);

  /**
   * The singleton instance for the era before the current one, 'Before Republic of China Era', which has the numeric value 0.
   */
  public static final MinguoEra BEFORE_ROC;

  /**
   * The singleton instance for the current era, 'Republic of China Era', which has the numeric value 1.
   */
  public static final MinguoEra ROC;

  /**
   * Obtains an instance of `MinguoEra` from an `int` value.
   * @param minguoEra the BEFORE_ROC/ROC value to represent, from 0 (BEFORE_ROC) to 1 (ROC)
   * @return the era singleton, not null
   * @throws DateTimeException if the value is invalid
   */
  public static MinguoEra of(int minguoEra);

  /**
   * Gets the numeric era `int` value.
   * @return the era value, from 0 (BEFORE_ROC) to 1 (ROC)
   */
  public int getValue();

  /**
   * Gets the textual representation of this era.
   * @param style the style of the text required, not null
   * @param locale the locale to use, not null
   * @return the text value of the era, not null
   */
  public String getDisplayName(TextStyle style, Locale locale);
}
