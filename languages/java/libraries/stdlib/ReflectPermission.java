import java.lang.reflect.ReflectPermission;

/**
 * The Permission class for reflective operations.
 */
public class ReflectPermission extends BasicPermission {

  /**
   * Constructs a ReflectPermission with the specified name.
   * @param name the name of the ReflectPermission
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public ReflectPermission(String name);

  /**
   * Constructs a ReflectPermission with the specified name and actions.
   * @param name the name of the ReflectPermission
   * @param actions should be null
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public ReflectPermission(String name, String actions);
}
