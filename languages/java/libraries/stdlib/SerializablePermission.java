import java.io.SerializablePermission;

/**
 * This class is for Serializable permissions.
 */
public class SerializablePermission extends BasicPermission {

  /**
   * Creates a new SerializablePermission with the specified name.
   * @param name the name of the SerializablePermission.
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public SerializablePermission(String name);

  /**
   * Creates a new SerializablePermission object with the specified name.
   * @param name the name of the SerializablePermission.
   * @param actions currently unused and must be set to null
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalArgumentException if `name` is empty.
   */
  public SerializablePermission(String name, String actions);
}
