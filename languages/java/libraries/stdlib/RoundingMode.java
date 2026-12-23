import java.math.RoundingMode;

/**
 * Specifies a rounding policy for numerical operations capable of discarding precision.
 */
public class RoundingMode {

  /**
   * Return the RoundingMode constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static RoundingMode[] values();

  /**
   * Look up a RoundingMode constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static RoundingMode valueOf(String name);

  /**
   * Rounding mode to round away from zero.
   */
  public static final RoundingMode UP;

  /**
   * Rounding mode to round towards zero.
   */
  public static final RoundingMode DOWN;

  /**
   * Rounding mode to round towards positive infinity.
   */
  public static final RoundingMode CEILING;

  /**
   * Rounding mode to round towards negative infinity.
   */
  public static final RoundingMode FLOOR;

  /**
   * Rounding mode to round towards `"nearest neighbor"` unless both neighbors are equidistant, in which case round up.
   */
  public static final RoundingMode HALF_UP;

  /**
   * Rounding mode to round towards `"nearest neighbor"` unless both neighbors are equidistant, in which case round down.
   */
  public static final RoundingMode HALF_DOWN;

  /**
   * Rounding mode to round towards the `"nearest neighbor"` unless both neighbors are equidistant, in which case, round towards the even neighbor.
   */
  public static final RoundingMode HALF_EVEN;

  /**
   * Rounding mode to assert that the requested operation has an exact result, hence no rounding is necessary.
   */
  public static final RoundingMode UNNECESSARY;

  /**
   * Returns the `RoundingMode` object corresponding to a legacy integer rounding mode constant in `BigDecimal`.
   * @param rm legacy integer rounding mode to convert
   * @return `RoundingMode` corresponding to the given integer.
   * @throws IllegalArgumentException integer is out of range
   */
  public static RoundingMode valueOf(int rm);
}
