import java.net.NetPermission;

/**
 * This class is for various network permissions.
 */
public class NetPermission extends BasicPermission {

  /**
   * Creates a new NetPermission with the specified name.
   * @param name the name of the NetPermission.
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public NetPermission(String name);

  /**
   * Creates a new NetPermission object with the specified name.
   * @param name the name of the NetPermission.
   * @param actions should be null.
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public NetPermission(String name, String actions);
}
