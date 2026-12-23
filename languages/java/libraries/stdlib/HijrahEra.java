import java.time.chrono.HijrahEra;

/**
 * An era in the Hijrah calendar system.
 */
public class HijrahEra extends Era {

  /**
   * Return the HijrahEra constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static HijrahEra[] values();

  /**
   * Look up a HijrahEra constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static HijrahEra valueOf(String name);

  /**
   * The singleton instance for the current era, 'Anno Hegirae', which has the numeric value 1.
   */
  public static final HijrahEra AH;

  /**
   * Obtains an instance of `HijrahEra` from an `int` value.
   * @param hijrahEra the era to represent, only 1 supported
   * @return the HijrahEra.AH singleton, not null
   * @throws DateTimeException if the value is invalid
   */
  public static HijrahEra of(int hijrahEra);

  /**
   * Gets the numeric era `int` value.
   * @return the era value, 1 (AH)
   */
  public int getValue();

  /**
   * Gets the range of valid values for the specified field.
   * @param field the field to query the range for, not null
   * @return the range of valid values for the field, not null
   * @throws DateTimeException if the range for the field cannot be obtained
   * @throws UnsupportedTemporalTypeException if the unit is not supported
   */
  public ValueRange range(TemporalField field);

  /**
   * Gets the textual representation of this era.
   * @param style the style of the text required, not null
   * @param locale the locale to use, not null
   * @return the text value of the era, not null
   */
  public String getDisplayName(TextStyle style, Locale locale);
}
