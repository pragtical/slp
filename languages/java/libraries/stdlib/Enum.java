/**
 * This is the common base class of all Java language enumeration classes.
 */
public class Enum extends Constable, Comparable, Serializable {

  /**
   * Returns the name of this enum constant, exactly as declared in its enum declaration.
   * @return the name of this enum constant
   */
  public String name();

  /**
   * Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
   * @return the ordinal of this enumeration constant
   */
  public int ordinal();

  /**
   * Returns the name of this enum constant, as contained in the declaration.
   * @return the name of this enum constant
   */
  public String toString();

  /**
   * Returns true if the specified object is equal to this enum constant.
   * @param other the object to be compared for equality with this object.
   * @return true if the specified object is equal to this enum constant.
   */
  public boolean equals(Object other);

  /**
   * Returns a hash code for this enum constant.
   * @return a hash code for this enum constant.
   */
  public int hashCode();

  /**
   * Compares this enum with the specified object for order.
   */
  public int compareTo(E o);

  /**
   * Returns the Class object corresponding to this enum constant's enum type.
   * @return the Class object corresponding to this enum constant's enum type
   */
  public Class<E> getDeclaringClass();

  /**
   * Returns an enum descriptor `EnumDesc` for this instance, if one can be constructed, or an empty `Optional` if one cannot be.
   * @return An `Optional` containing the resulting nominal descriptor, or an empty `Optional` if one cannot be constructed.
   */
  public Optional<EnumDesc<E>> describeConstable();

  /**
   * Returns the enum constant of the specified enum class with the specified name.
   * @param enumClass the `Class` object of the enum class from which to return a constant
   * @param name the name of the constant to return
   * @return the enum constant of the specified enum class with the specified name
   * @throws IllegalArgumentException if the specified enum class has no constant with the specified name, or the specified class object does not represent an enum class
   * @throws NullPointerException if `enumClass` or `name` is null
   */
  public static T valueOf(Class<T> enumClass, String name);
}
