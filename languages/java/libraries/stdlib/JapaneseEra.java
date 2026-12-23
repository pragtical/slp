import java.time.chrono.JapaneseEra;

/**
 * An era in the Japanese Imperial calendar system.
 */
public class JapaneseEra extends Era, Serializable {

  /**
   * The singleton instance for the 'Meiji' era (1868-01-01 - 1912-07-29) which has the value -1.
   */
  public static final JapaneseEra MEIJI;

  /**
   * The singleton instance for the 'Taisho' era (1912-07-30 - 1926-12-24) which has the value 0.
   */
  public static final JapaneseEra TAISHO;

  /**
   * The singleton instance for the 'Showa' era (1926-12-25 - 1989-01-07) which has the value 1.
   */
  public static final JapaneseEra SHOWA;

  /**
   * The singleton instance for the 'Heisei' era (1989-01-08 - 2019-04-30) which has the value 2.
   */
  public static final JapaneseEra HEISEI;

  /**
   * The singleton instance for the 'Reiwa' era (2019-05-01 - ) which has the value 3.
   */
  public static final JapaneseEra REIWA;

  /**
   * Obtains an instance of `JapaneseEra` from an `int` value.
   * @param japaneseEra the era to represent
   * @return the `JapaneseEra` singleton, not null
   * @throws DateTimeException if the value is invalid
   */
  public static JapaneseEra of(int japaneseEra);

  /**
   * Returns the `JapaneseEra` with the name.
   * @param japaneseEra the japaneseEra name; non-null
   * @return the `JapaneseEra` singleton, never null
   * @throws IllegalArgumentException if there is not JapaneseEra with the specified name
   */
  public static JapaneseEra valueOf(String japaneseEra);

  /**
   * Returns an array of JapaneseEras.
   * @return an array of JapaneseEras
   */
  public static JapaneseEra[] values();

  /**
   * Gets the textual representation of this era.
   * @param style the style of the text required, not null
   * @param locale the locale to use, not null
   * @return the text value of the era, not null
   */
  public String getDisplayName(TextStyle style, Locale locale);

  /**
   * Gets the numeric era `int` value.
   * @return the era value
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
   * Return a textual representation of this `JapaneseEra` for diagnostics. Avoid relying on its exact formatting for persistence.
   */
  public String toString();
}
