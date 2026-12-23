import java.io.ObjectStreamField;

/**
 * A description of a Serializable field from a Serializable class.
 */
public class ObjectStreamField extends Comparable {

  /**
   * Create a Serializable field with the specified type.
   * @param name the name of the serializable field
   * @param type the `Class` object of the serializable field
   */
  public ObjectStreamField(String name, Class<?> type);

  /**
   * Creates an ObjectStreamField representing a serializable field with the given name and type.
   * @param name field name
   * @param type field type
   * @param unshared if false, write/read field values in the same manner as writeObject/readObject; if true, write/read in the same manner as writeUnshared/readUnshared
   */
  public ObjectStreamField(String name, Class<?> type, boolean unshared);

  /**
   * Get the name of this field.
   * @return a `String` representing the name of the serializable field
   */
  public String getName();

  /**
   * Get the type of the field.
   * @return a `Class` object representing the type of the serializable field
   */
  public Class<?> getType();

  /**
   * Returns character encoding of field type.
   * @return the typecode of the serializable field
   */
  public char getTypeCode();

  /**
   * Return the JVM type signature.
   * @return null if this field has a primitive type.
   */
  public String getTypeString();

  /**
   * Offset of field within instance data.
   * @return the offset of this field
   */
  public int getOffset();

  /**
   * Return true if this field has a primitive type.
   * @return true if and only if this field corresponds to a primitive type
   */
  public boolean isPrimitive();

  /**
   * Returns boolean value indicating whether or not the serializable field represented by this ObjectStreamField instance is unshared.
   * @return `true` if this field is unshared
   */
  public boolean isUnshared();

  /**
   * Compare this field with another `ObjectStreamField`.
   */
  public int compareTo(Object obj);

  /**
   * Return a string that describes this field.
   */
  public String toString();
}
