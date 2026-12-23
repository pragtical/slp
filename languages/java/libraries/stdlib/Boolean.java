/**
 * The `Boolean` class is the `wrapper class` for values of the primitive type `boolean`.
 */
public class Boolean extends Serializable, Comparable, Constable {

  /**
   * The `Boolean` object corresponding to the primitive value `true`.
   */
  public static final Boolean TRUE;

  /**
   * The `Boolean` object corresponding to the primitive value `false`.
   */
  public static final Boolean FALSE;

  /**
   * The Class object representing the primitive type boolean.
   */
  public static final Class<Boolean> TYPE;

  /**
   * Allocates a `Boolean` object representing the `value` argument.
   * @param value the value of the `Boolean`.
   */
  public Boolean(boolean value);

  /**
   * Allocates a `Boolean` object representing the value `true` if the string argument is not `null` and is equal, ignoring case, to the string `"true"`.
   * @param s the string to be converted to a `Boolean`.
   */
  public Boolean(String s);

  /**
   * Parses the string argument as a boolean.
   * @param s the `String` containing the boolean representation to be parsed
   * @return the boolean represented by the string argument
   */
  public static boolean parseBoolean(String s);

  /**
   * Returns the value of this `Boolean` object as a boolean primitive.
   * @return the primitive `boolean` value of this object.
   */
  public boolean booleanValue();

  /**
   * Returns a `Boolean` instance representing the specified `boolean` value.
   * @param b a boolean value.
   * @return a `Boolean` instance representing `b`.
   */
  public static Boolean valueOf(boolean b);

  /**
   * Returns a `Boolean` with a value represented by the specified string.
   * @param s a string.
   * @return the `Boolean` value represented by the string.
   */
  public static Boolean valueOf(String s);

  /**
   * Returns a `String` object representing the specified boolean.
   * @param b the boolean to be converted
   * @return the string representation of the specified `boolean`
   */
  public static String toString(boolean b);

  /**
   * Returns a `String` object representing this Boolean's value.
   * @return a string representation of this object.
   */
  public String toString();

  /**
   * Returns a hash code for this `Boolean` object.
   * @return the integer `1231` if this object represents `true`; returns the integer `1237` if this object represents `false`.
   */
  public int hashCode();

  /**
   * Returns a hash code for a `boolean` value; compatible with `Boolean.hashCode()`.
   * @param value the value to hash
   * @return a hash code value for a `boolean` value.
   */
  public static int hashCode(boolean value);

  /**
   * Returns `true` if and only if the argument is not `null` and is a `Boolean` object that represents the same `boolean` value as this object.
   * @param obj the object to compare with.
   * @return `true` if the Boolean objects represent the same value; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns `true` if and only if the system property named by the argument exists and is equal to, ignoring case, the string `"true"`.
   * @param name the system property name.
   * @return the `boolean` value of the system property.
   */
  public static boolean getBoolean(String name);

  /**
   * Compares this `Boolean` instance with another.
   * @param b the `Boolean` instance to be compared
   * @return zero if this object represents the same boolean value as the argument; a positive value if this object represents true and the argument represents false; and a negative value if this object represents false and the argument represents true
   * @throws NullPointerException if the argument is `null`
   */
  public int compareTo(Boolean b);

  /**
   * Compares two `boolean` values.
   * @param x the first `boolean` to compare
   * @param y the second `boolean` to compare
   * @return the value `0` if `x == y`; a value less than `0` if `!x && y`; and a value greater than `0` if `x && !y`
   */
  public static int compare(boolean x, boolean y);

  /**
   * Returns the result of applying the logical AND operator to the specified `boolean` operands.
   * @param a the first operand
   * @param b the second operand
   * @return the logical AND of `a` and `b`
   */
  public static boolean logicalAnd(boolean a, boolean b);

  /**
   * Returns the result of applying the logical OR operator to the specified `boolean` operands.
   * @param a the first operand
   * @param b the second operand
   * @return the logical OR of `a` and `b`
   */
  public static boolean logicalOr(boolean a, boolean b);

  /**
   * Returns the result of applying the logical XOR operator to the specified `boolean` operands.
   * @param a the first operand
   * @param b the second operand
   * @return the logical XOR of `a` and `b`
   */
  public static boolean logicalXor(boolean a, boolean b);

  /**
   * Returns an `Optional` containing the nominal descriptor for this instance.
   * @return an `Optional` describing the `Boolean` instance
   */
  public Optional<DynamicConstantDesc<Boolean>> describeConstable();
}
