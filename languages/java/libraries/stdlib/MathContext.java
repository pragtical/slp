import java.math.MathContext;

/**
 * Immutable objects which encapsulate the context settings which describe certain rules for numerical operators, such as those implemented by the `BigDecimal` class.
 */
public class MathContext extends Serializable {

  /**
   * A `MathContext` object whose settings have the values required for unlimited precision arithmetic.
   */
  public static final MathContext UNLIMITED;

  /**
   * A `MathContext` object with a precision setting matching the precision of the IEEE 754-2019 decimal32 format, 7 digits, and a rounding mode of `HALF_EVEN`.
   */
  public static final MathContext DECIMAL32;

  /**
   * A `MathContext` object with a precision setting matching the precision of the IEEE 754-2019 decimal64 format, 16 digits, and a rounding mode of `HALF_EVEN`.
   */
  public static final MathContext DECIMAL64;

  /**
   * A `MathContext` object with a precision setting matching the precision of the IEEE 754-2019 decimal128 format, 34 digits, and a rounding mode of `HALF_EVEN`.
   */
  public static final MathContext DECIMAL128;

  /**
   * Constructs a new `MathContext` with the specified precision and the `HALF_UP` rounding mode.
   * @param setPrecision The non-negative `int` precision setting.
   * @throws IllegalArgumentException if the `setPrecision` parameter is less than zero.
   */
  public MathContext(int setPrecision);

  /**
   * Constructs a new `MathContext` with a specified precision and rounding mode.
   * @param setPrecision The non-negative `int` precision setting.
   * @param setRoundingMode The rounding mode to use.
   * @throws IllegalArgumentException if the `setPrecision` parameter is less than zero.
   * @throws NullPointerException if the rounding mode argument is `null`
   */
  public MathContext(int setPrecision, RoundingMode setRoundingMode);

  /**
   * Constructs a new `MathContext` from a string.
   * @param val The string to be parsed
   * @throws IllegalArgumentException if the precision section is out of range or of incorrect format
   * @throws NullPointerException if the argument is `null`
   */
  public MathContext(String val);

  /**
   * Returns the `precision` setting.
   * @return an `int` which is the value of the `precision` setting
   */
  public int getPrecision();

  /**
   * Returns the roundingMode setting.
   * @return a `RoundingMode` object which is the value of the `roundingMode` setting
   */
  public RoundingMode getRoundingMode();

  /**
   * Compares this `MathContext` with the specified `Object` for equality.
   * @param x `Object` to which this `MathContext` is to be compared.
   * @return `true` if and only if the specified `Object` is a `MathContext` object which has exactly the same settings as this object
   */
  public boolean equals(Object x);

  /**
   * Returns the hash code for this `MathContext`.
   * @return hash code for this `MathContext`
   */
  public int hashCode();

  /**
   * Returns the string representation of this `MathContext`.
   * @return a `String` representing the context settings
   */
  public String toString();
}
