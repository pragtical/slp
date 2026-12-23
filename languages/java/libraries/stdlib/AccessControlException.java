import java.security.AccessControlException;

/**
 * This exception was originally thrown by the `AccessController` to indicate that a requested access was denied.
 */
public class AccessControlException extends SecurityException {

  /**
   * Constructs an `AccessControlException` with the specified, detailed message.
   * @param s the detail message.
   */
  public AccessControlException(String s);

  /**
   * Constructs an `AccessControlException` with the specified, detailed message, and the requested permission that caused the exception.
   * @param s the detail message.
   * @param p the permission that caused the exception.
   */
  public AccessControlException(String s, Permission p);

  /**
   * Gets the `Permission` object associated with this exception, or `null` if there was no corresponding `Permission` object.
   * @return the Permission object.
   */
  public Permission getPermission();
}
