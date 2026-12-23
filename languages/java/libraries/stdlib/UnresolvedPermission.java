import java.security.UnresolvedPermission;

/**
 * The `UnresolvedPermission` class used to hold Permissions that were "unresolved" when the `Policy` was initialized.
 */
public class UnresolvedPermission extends Permission, Serializable {

  /**
   * Creates a new `UnresolvedPermission` containing the permission information needed later to actually create a Permission of the specified class, when the permission is resolved.
   * @param type the class name of the Permission class that will be created when this unresolved permission is resolved.
   * @param name the name of the permission.
   * @param actions the actions of the permission.
   */
  public UnresolvedPermission(String type, String name, String actions, Certificate[] certs);

  /**
   * This method always returns `false` for unresolved permissions.
   * @param p the permission to check against.
   * @return `false`.
   */
  public boolean implies(Permission p);

  /**
   * Checks two `UnresolvedPermission` objects for equality.
   * @param obj the object we are testing for equality with this object.
   * @return true if `obj` is an `UnresolvedPermission`, and has the same type (class) name, permission name, actions, and certificates as this object.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns the canonical string representation of the actions, which currently is the empty string "", since there are no actions for an `UnresolvedPermission`.
   * @return the empty string "".
   */
  public String getActions();

  /**
   * Get the type (class name) of the underlying permission that has not been resolved.
   * @return the type (class name) of the underlying permission that has not been resolved
   */
  public String getUnresolvedType();

  /**
   * Get the target name of the underlying permission that has not been resolved.
   * @return the target name of the underlying permission that has not been resolved, or `null`, if there is no target name
   */
  public String getUnresolvedName();

  /**
   * Get the actions for the underlying permission that has not been resolved.
   * @return the actions for the underlying permission that has not been resolved, or `null` if there are no actions
   */
  public String getUnresolvedActions();

  /**
   * Get the signer certificates (without any supporting chain) for the underlying permission that has not been resolved.
   * @return the signer certificates for the underlying permission that has not been resolved, or `null`, if there are no signer certificates. Returns a new array each time this method is called.
   */
  public Certificate[] getUnresolvedCerts();

  /**
   * Returns a string describing this `UnresolvedPermission`.
   * @return information about this `UnresolvedPermission`.
   */
  public String toString();

  /**
   * Returns a new PermissionCollection object for storing `UnresolvedPermission` objects.
   * @return a new PermissionCollection object suitable for storing `UnresolvedPermissions`.
   */
  public PermissionCollection newPermissionCollection();
}
