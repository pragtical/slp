import java.util.PropertyPermission;

/**
 * This class is for property permissions.
 */
public class PropertyPermission extends BasicPermission {

  /**
   * Creates a new PropertyPermission object with the specified name.
   * @param name the name of the PropertyPermission.
   * @param actions the actions string.
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty or if `actions` is invalid.
   */
  public PropertyPermission(String name, String actions);

  /**
   * Checks if this PropertyPermission object "implies" the specified permission.
   * @param p the permission to check against.
   * @return true if the specified permission is implied by this object, false if not.
   */
  public boolean implies(Permission p);

  /**
   * Checks two PropertyPermission objects for equality.
   * @param obj the object we are testing for equality with this object.
   * @return true if obj is a PropertyPermission, and has the same name and actions as this PropertyPermission object.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this object.
   * @return a hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns the "canonical string representation" of the actions.
   * @return the canonical string representation of the actions.
   */
  public String getActions();

  /**
   * Returns a new PermissionCollection object for storing PropertyPermission objects.
   * @return a new PermissionCollection object suitable for storing PropertyPermissions.
   */
  public PermissionCollection newPermissionCollection();
}
