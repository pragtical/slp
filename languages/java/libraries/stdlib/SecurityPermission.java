import java.security.SecurityPermission;

/**
 * This class is for security permissions.
 */
public class SecurityPermission extends BasicPermission {

  /**
   * Creates a new `SecurityPermission` with the specified name.
   * @param name the name of the `SecurityPermission`
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public SecurityPermission(String name);

  /**
   * Creates a new `SecurityPermission` object with the specified name.
   * @param name the name of the `SecurityPermission`
   * @param actions should be `null`.
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public SecurityPermission(String name, String actions);
}
