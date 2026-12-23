import java.security.Permission;

/**
 * Abstract class for representing access to a system resource.
 */
public class Permission extends Guard, Serializable {

  /**
   * Implements the guard interface for a permission.
   * @param object the object being guarded (currently ignored).
   * @throws SecurityException always
   */
  public void checkGuard(Object object);

  /**
   * Checks if the specified permission's actions are "implied by" this object's actions.
   * @param permission the permission to check against.
   * @return `true` if the specified permission is implied by this object, `false` if not.
   */
  public boolean implies(Permission permission);

  /**
   * Checks two `Permission` objects for equality.
   * @param obj the object we are testing for equality with this object.
   * @return `true` if both `Permission` objects are equivalent.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this `Permission` object.
   * @return a hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns the name of this `Permission`.
   * @return the name of this `Permission`.
   */
  public String getName();

  /**
   * Returns the actions as a `String`.
   * @return the actions of this `Permission`.
   */
  public String getActions();

  /**
   * Returns an empty `PermissionCollection` for a given `Permission` object, or `null` if one is not defined.
   * @return a new `PermissionCollection` object for this type of `Permission`, or `null` if one is not defined.
   */
  public PermissionCollection newPermissionCollection();

  /**
   * Returns a string describing this `Permission`.
   * @return information about this `Permission`.
   */
  public String toString();
}
