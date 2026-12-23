import javax.net.ssl.SSLPermission;

/**
 * This class is for various network permissions.
 */
public class SSLPermission extends BasicPermission {

  /**
   * Creates a new SSLPermission with the specified name.
   * @param name the name of the SSLPermission.
   * @throws NullPointerException if `name` is null.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public SSLPermission(String name);

  /**
   * Creates a new SSLPermission object with the specified name.
   * @param name the name of the SSLPermission.
   * @param actions ignored.
   * @throws NullPointerException if `name` is null.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public SSLPermission(String name, String actions);
}
