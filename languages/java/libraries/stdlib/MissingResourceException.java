import java.util.MissingResourceException;

/**
 * Signals that a resource is missing.
 */
public class MissingResourceException extends RuntimeException {

  /**
   * Constructs a MissingResourceException with the specified information.
   * @param s the detail message
   * @param className the name of the resource class
   * @param key the key for the missing resource.
   */
  public MissingResourceException(String s, String className, String key);

  /**
   * Gets parameter passed by constructor.
   * @return the name of the resource class
   */
  public String getClassName();

  /**
   * Gets parameter passed by constructor.
   * @return the key for the missing resource
   */
  public String getKey();
}
