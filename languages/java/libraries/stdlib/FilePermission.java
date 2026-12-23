import java.io.FilePermission;

/**
 * This class represents access to a file or directory.
 */
public class FilePermission extends Permission, Serializable {

  /**
   * Creates a new FilePermission object with the specified actions.
   * @param path the pathname of the file/directory.
   * @param actions the action string.
   * @throws IllegalArgumentException if actions is `null`, empty, malformed or contains an action other than the specified possible actions
   */
  public FilePermission(String path, String actions);

  /**
   * Checks if this FilePermission object "implies" the specified permission.
   * @param p the permission to check against.
   * @return `true` if the specified permission is not `null` and is implied by this object, `false` otherwise.
   */
  public boolean implies(Permission p);

  /**
   * Checks two FilePermission objects for equality.
   * @param obj the object we are testing for equality with this object.
   * @return `true` if obj is a FilePermission, and has the same pathname and actions as this FilePermission object, `false` otherwise.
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
   * Returns a new PermissionCollection object for storing FilePermission objects.
   * @return a new PermissionCollection object suitable for storing FilePermissions.
   */
  public PermissionCollection newPermissionCollection();
}
