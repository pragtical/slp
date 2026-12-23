import java.security.BasicPermission;

/**
 * The `BasicPermission` class extends the `Permission` class, and can be used as the base class for permissions that want to follow the same naming convention as `BasicPermission`.
 */
public class BasicPermission extends Permission, Serializable {

  /**
   * Checks if the specified permission is "implied" by this object.
   * @param p the permission to check against.
   * @return `true` if the passed permission is equal to or implied by this permission, `false` otherwise.
   */
  public boolean implies(Permission p);

  /**
   * Checks two `BasicPermission` objects for equality.
   * @param obj the object we are testing for equality with this object.
   * @return `true` if `obj`'s class is the same as this object's class and has the same name as this `BasicPermission` object, `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns the canonical string representation of the actions, which currently is the empty string "", since there are no actions for a `BasicPermission`.
   * @return the empty string "".
   */
  public String getActions();

  /**
   * Returns a new `PermissionCollection` object for storing `BasicPermission` objects.
   * @return a new `PermissionCollection` object suitable for storing `BasicPermission` objects.
   */
  public PermissionCollection newPermissionCollection();
}
