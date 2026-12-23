import java.time.chrono.ThaiBuddhistEra;

/**
 * An era in the Thai Buddhist calendar system.
 */
public class ThaiBuddhistEra extends Era {

  /**
   * Return the ThaiBuddhistEra constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static ThaiBuddhistEra[] values();

  /**
   * Look up a ThaiBuddhistEra constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static ThaiBuddhistEra valueOf(String name);

  /**
   * The singleton instance for the era before the current one, 'Before Buddhist Era', which has the numeric value 0.
   */
  public static final ThaiBuddhistEra BEFORE_BE;

  /**
   * The singleton instance for the current era, 'Buddhist Era', which has the numeric value 1.
   */
  public static final ThaiBuddhistEra BE;

  /**
   * Obtains an instance of `ThaiBuddhistEra` from an `int` value.
   * @param thaiBuddhistEra the era to represent, from 0 to 1
   * @return the BuddhistEra singleton, never null
   * @throws DateTimeException if the era is invalid
   */
  public static ThaiBuddhistEra of(int thaiBuddhistEra);

  /**
   * Gets the numeric era `int` value.
   * @return the era value, from 0 (BEFORE_BE) to 1 (BE)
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
