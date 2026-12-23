import java.security.Permissions;

/**
 * This class represents a heterogeneous collection of permissions.
 */
public class Permissions extends PermissionCollection, Serializable {

  /**
   * Creates a new `Permissions` object containing no `PermissionCollection` objects.
   */
  public Permissions();

  /**
   * Adds a `Permission` object to the `PermissionCollection` for the class the permission belongs to.
   * @param permission the `Permission` object to add.
   * @throws SecurityException if this `Permissions` object is marked as readonly.
   */
  public void add(Permission permission);

  /**
   * Checks to see if this object's `PermissionCollection` for permissions of the specified permission's class implies the permissions expressed in the permission object.
   * @param permission the `Permission` object to check.
   * @return `true` if "permission" is implied by the permissions in the `PermissionCollection` it belongs to, `false` if not.
   */
  public boolean implies(Permission permission);

  /**
   * Returns an enumeration of all the `Permission` objects in all the `PermissionCollection` objects in this `Permissions` object.
   * @return an enumeration of all the `Permission` objects.
   */
  public Enumeration<Permission> elements();
}
