/**
 * This class is for runtime permissions.
 */
public class RuntimePermission extends BasicPermission {

  /**
   * Creates a new RuntimePermission with the specified name.
   * @param name the name of the RuntimePermission.
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public RuntimePermission(String name);

  /**
   * Creates a new RuntimePermission object with the specified name.
   * @param name the name of the RuntimePermission.
   * @param actions should be null.
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public RuntimePermission(String name, String actions);
}
