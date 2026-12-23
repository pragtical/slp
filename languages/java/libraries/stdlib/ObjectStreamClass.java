import java.io.ObjectStreamClass;

/**
 * Serialization's descriptor for classes.
 */
public class ObjectStreamClass extends Serializable {

  /**
   * serialPersistentFields value indicating no serializable fields
   */
  public static final ObjectStreamField[] NO_FIELDS;

  /**
   * Find the descriptor for a class that can be serialized.
   * @param cl class for which to get the descriptor
   * @return the class descriptor for the specified class
   */
  public static ObjectStreamClass lookup(Class<?> cl);

  /**
   * Returns the descriptor for any class, regardless of whether it implements `Serializable`.
   * @param cl class for which to get the descriptor
   * @return the class descriptor for the specified class
   */
  public static ObjectStreamClass lookupAny(Class<?> cl);

  /**
   * Returns the name of the class described by this descriptor.
   * @return a string representing the name of the class
   */
  public String getName();

  /**
   * Return the serialVersionUID for this class.
   * @return the SUID of the class described by this descriptor
   */
  public long getSerialVersionUID();

  /**
   * Return the class in the local VM that this version is mapped to.
   * @return the `Class` instance that this descriptor represents
   */
  public Class<?> forClass();

  /**
   * Return an array of the fields of this serializable class.
   * @return an array containing an element for each persistent field of this class. Returns an array of length zero if there are no fields.
   */
  public ObjectStreamField[] getFields();

  /**
   * Get the field of this class by name.
   * @param name the name of the data field to look for
   * @return The ObjectStreamField object of the named field or null if there is no such named field.
   */
  public ObjectStreamField getField(String name);

  /**
   * Return a string describing this ObjectStreamClass.
   */
  public String toString();
}
