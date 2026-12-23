import java.nio.file.LinkPermission;

/**
 * The `Permission` class for link creation operations.
 */
public class LinkPermission extends BasicPermission {

  /**
   * Constructs a `LinkPermission` with the specified name.
   * @param name the name of the permission. It must be "hard" or "symbolic".
   * @throws IllegalArgumentException if name is empty or invalid
   */
  public LinkPermission(String name);

  /**
   * Constructs a `LinkPermission` with the specified name.
   * @param name the name of the permission; must be "hard" or "symbolic".
   * @param actions the actions for the permission; must be the empty string or `null`
   * @throws IllegalArgumentException if name is empty or invalid, or actions is a non-empty string
   */
  public LinkPermission(String name, String actions);
}
