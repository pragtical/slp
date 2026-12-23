/**
 * The abstract class `Number` is the superclass of platform classes representing numeric values that are convertible to the primitive types `byte`, `double`, `float`, `int`, `long`, and `short`.
 */
public class Number extends Serializable {

  /**
   * Returns the value of the specified number as an `int`.
   * @return the numeric value represented by this object after conversion to type `int`.
   */
  public int intValue();

  /**
   * Returns the value of the specified number as a `long`.
   * @return the numeric value represented by this object after conversion to type `long`.
   */
  public long longValue();

  /**
   * Returns the value of the specified number as a `float`.
   * @return the numeric value represented by this object after conversion to type `float`.
   */
  public float floatValue();

  /**
   * Returns the value of the specified number as a `double`.
   * @return the numeric value represented by this object after conversion to type `double`.
   */
  public double doubleValue();

  /**
   * Returns the value of the specified number as a `byte`.
   * @return the numeric value represented by this object after conversion to type `byte`.
   */
  public byte byteValue();

  /**
   * Returns the value of the specified number as a `short`.
   * @return the numeric value represented by this object after conversion to type `short`.
   */
  public short shortValue();
}
