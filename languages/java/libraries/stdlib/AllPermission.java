import java.security.AllPermission;

/**
 * The `AllPermission` is a permission that implies all other permissions.
 */
public class AllPermission extends Permission {

  /**
   * Creates a new `AllPermission` object.
   */
  public AllPermission();

  /**
   * Creates a new `AllPermission` object.
   * @param name ignored
   * @param actions ignored.
   */
  public AllPermission(String name, String actions);

  /**
   * Checks if the specified permission is "implied" by this object.
   * @param p the permission to check against.
   * @return return
   */
  public boolean implies(Permission p);

  /**
   * Checks two `AllPermission` objects for equality.
   * @param obj the object we are testing for equality with this object.
   * @return true if `obj` is an `AllPermission`, false otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns the canonical string representation of the actions.
   * @return the actions.
   */
  public String getActions();

  /**
   * Returns a new `PermissionCollection` for storing `AllPermission` objects.
   * @return a new `PermissionCollection` suitable for storing `AllPermission` objects.
   */
  public PermissionCollection newPermissionCollection();
}
