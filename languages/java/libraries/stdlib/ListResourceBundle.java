import java.util.ListResourceBundle;

/**
 * `ListResourceBundle` is an abstract subclass of `ResourceBundle` that manages resources for a locale in a convenient and easy to use list.
 */
public class ListResourceBundle extends ResourceBundle {

  /**
   * Look up `key` in this bundle. A missing entry returns `null` so the caller can try the parent bundle.
   */
  public Object handleGetObject(String key);

  /**
   * Returns an `Enumeration` of the keys contained in this `ResourceBundle` and its parent bundles.
   * @return an `Enumeration` of the keys contained in this `ResourceBundle` and its parent bundles.
   */
  public Enumeration<String> getKeys();
}
