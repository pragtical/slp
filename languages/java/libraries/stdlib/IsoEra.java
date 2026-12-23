import java.time.chrono.IsoEra;

/**
 * An era in the ISO calendar system.
 */
public class IsoEra extends Era {

  /**
   * Return the IsoEra constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static IsoEra[] values();

  /**
   * Look up a IsoEra constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static IsoEra valueOf(String name);

  /**
   * The singleton instance for the era before the current one, 'Before Current Era', which has the numeric value 0.
   */
  public static final IsoEra BCE;

  /**
   * The singleton instance for the current era, 'Current Era', which has the numeric value 1.
   */
  public static final IsoEra CE;

  /**
   * Obtains an instance of `IsoEra` from an `int` value.
   * @param isoEra the BCE/CE value to represent, from 0 (BCE) to 1 (CE)
   * @return the era singleton, not null
   * @throws DateTimeException if the value is invalid
   */
  public static IsoEra of(int isoEra);

  /**
   * Gets the numeric era `int` value.
   * @return the era value, from 0 (BCE) to 1 (CE)
   */
  public int getValue();
}
