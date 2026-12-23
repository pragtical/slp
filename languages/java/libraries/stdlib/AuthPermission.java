import javax.security.auth.AuthPermission;

/**
 * This class is for authentication permissions.
 */
public class AuthPermission extends BasicPermission {

  /**
   * Creates a new AuthPermission with the specified name.
   * @param name the name of the AuthPermission
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public AuthPermission(String name);

  /**
   * Creates a new AuthPermission object with the specified name.
   * @param name the name of the AuthPermission
   * @param actions should be null.
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public AuthPermission(String name, String actions);
}
