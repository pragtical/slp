import java.net.SocketPermission;

/**
 * This class represents access to a network via sockets.
 */
public class SocketPermission extends Permission, Serializable {

  /**
   * Creates a new SocketPermission object with the specified actions.
   * @param host the hostname or IP address of the computer, optionally including a colon followed by a port or port range.
   * @param action the action string.
   * @throws NullPointerException if any parameters are null
   * @throws IllegalArgumentException if the format of `host` is invalid, or if the `action` string is empty, malformed, or contains an action other than the specified possible actions
   */
  public SocketPermission(String host, String action);

  /**
   * Checks if this socket permission object "implies" the specified permission.
   * @param p the permission to check against.
   * @return true if the specified permission is implied by this object, false if not.
   */
  public boolean implies(Permission p);

  /**
   * Checks two SocketPermission objects for equality.
   * @param obj the object to test for equality with this object.
   * @return true if obj is a SocketPermission, and has the same hostname, port range, and actions as this SocketPermission object. However, port range will be ignored in the comparison if obj only contains the action, 'resolve'.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code value for this object.
   * @return a hash code value for this object.
   */
  public int hashCode();

  /**
   * Returns the canonical string representation of the actions.
   * @return the canonical string representation of the actions.
   */
  public String getActions();

  /**
   * Returns a new PermissionCollection object for storing SocketPermission objects.
   * @return a new PermissionCollection object suitable for storing SocketPermissions.
   */
  public PermissionCollection newPermissionCollection();
}
