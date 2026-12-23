import java.security.PermissionCollection;

/**
 * Abstract class representing a collection of Permission objects.
 */
public class PermissionCollection extends Serializable {

  /**
   * Adds a permission object to the current collection of permission objects.
   * @param permission the Permission object to add.
   * @throws SecurityException if this `PermissionCollection` object has been marked readonly
   * @throws IllegalArgumentException if this `PermissionCollection` object is a homogeneous collection and the permission is not of the correct type.
   */
  public void add(Permission permission);

  /**
   * Checks to see if the specified permission is implied by the collection of `Permission` objects held in this `PermissionCollection`.
   * @param permission the `Permission` object to compare.
   * @return `true` if "permission" is implied by the permissions in the collection, `false` if not.
   */
  public boolean implies(Permission permission);

  /**
   * Returns an enumeration of all the Permission objects in the collection.
   * @return an enumeration of all the Permissions.
   */
  public Enumeration<Permission> elements();

  /**
   * Returns a stream of all the Permission objects in the collection.
   * @return a stream of all the Permissions.
   */
  public Stream<Permission> elementsAsStream();

  /**
   * Marks this `PermissionCollection` object as "readonly".
   */
  public void setReadOnly();

  /**
   * Returns `true` if this `PermissionCollection` object is marked as readonly.
   * @return `true` if this `PermissionCollection` object is marked as readonly, `false` otherwise.
   */
  public boolean isReadOnly();

  /**
   * Returns a string describing this `PermissionCollection` object, providing information about all the permissions it contains.
   * @return information about this `PermissionCollection` object, as described above.
   */
  public String toString();
}
